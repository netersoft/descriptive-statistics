import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../view/redirection.dart';
import '../../view/screens/course/course_topic_screen.dart';
import '../../view/screens/main_screen.dart';
import '../../view/screens/onboarding/intro_screen.dart';
import '../../view/screens/settings/privacy_policy_screen.dart';
import '../../view/screens/settings/settings_screen.dart';
import 'swipeable_page_route.dart';

part 'app_route.g.dart';

class RedirectionExtra {
  final List<String> routes;
  final Map<String, dynamic> params;
  const RedirectionExtra({this.routes = const [], this.params = const {}});
}

@TypedGoRoute<RedirectionRoute>(path: '/')
class RedirectionRoute extends GoRouteData with $RedirectionRoute {
  const RedirectionRoute({this.$extra});

  final RedirectionExtra? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) => const Redirection();
}

@TypedGoRoute<IntroRoute>(path: '/intro')
class IntroRoute extends GoRouteData with $IntroRoute {
  const IntroRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const IntroScreen();
}

@TypedGoRoute<MainRoute>(
  path: '/main',
  routes: [
    TypedGoRoute<SettingsRoute>(path: 'other/settings'),
    TypedGoRoute<PrivacyPolicyRoute>(path: 'other/privacy'),
    TypedGoRoute<CourseTopicRoute>(path: 'course/:topicId'),
  ],
)
class MainRoute extends GoRouteData with $MainRoute {
  const MainRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const MainScreen();
}

class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => SwipeablePage<void>(builder: (context) => const SettingsScreen());
}

class PrivacyPolicyRoute extends GoRouteData with $PrivacyPolicyRoute {
  const PrivacyPolicyRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => SwipeablePage<void>(builder: (context) => const PrivacyPolicyScreen());
}

class CourseTopicRoute extends GoRouteData with $CourseTopicRoute {
  const CourseTopicRoute({required this.topicId});

  final String topicId;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => SwipeablePage<void>(
    // One page per topic: without a distinct key, replacing a topic with its sibling
    // updates the page in place and the screen keeps showing the old topic.
    key: ValueKey('course-topic-$topicId'),
    builder: (context) => CourseTopicScreen(topicId: topicId),
  );
}
