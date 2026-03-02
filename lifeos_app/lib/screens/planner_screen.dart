import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primary,
        elevation: 8,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildDateStrip(),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
                child: Column(
                  children: [
                    _buildCurrentTask(),
                    const SizedBox(height: 12),
                    _buildUpcomingTask1(),
                    const SizedBox(height: 12),
                    _buildUpcomingTask2(),
                    const SizedBox(height: 12),
                    _buildUpcomingTask3(),
                    const SizedBox(height: 12),
                    _buildEmptySlot(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Today',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Wednesday, Oct 25',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceDark,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Icon(Icons.search,
                    color: Colors.white.withOpacity(0.7), size: 20),
              ),
              const SizedBox(width: 12),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppTheme.primary, AppTheme.accentPurple],
                  ),
                  border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                ),
                child: ClipOval(
                  child: Container(
                    color: AppTheme.primary.withOpacity(0.5),
                    child: const Icon(Icons.person, color: Colors.white, size: 22),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateStrip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildDateItem('M', '23', false),
          _buildDateItem('T', '24', false),
          _buildDateItem('W', '25', true),
          _buildDateItem('T', '26', false),
          _buildDateItem('F', '27', false),
          _buildDateItem('S', '28', false, isFuture: true),
        ],
      ),
    );
  }

  Widget _buildDateItem(String day, String date, bool isActive,
      {bool isFuture = false}) {
    return Container(
      width: 50,
      height: 70,
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppTheme.primary.withOpacity(0.3),
                  blurRadius: 12,
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              color: isActive
                  ? Colors.white.withOpacity(0.8)
                  : AppTheme.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: isActive
                  ? Colors.white
                  : isFuture
                      ? AppTheme.textSecondary
                      : Colors.white,
              fontSize: 18,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
            ),
          ),
          if (isActive) ...[
            const SizedBox(height: 4),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCurrentTask() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.primary, width: 3),
                color: AppTheme.backgroundDark,
              ),
            ),
            Container(
              width: 2,
              height: 180,
              color: Colors.white.withOpacity(0.08),
            ),
          ],
        ),
        const SizedBox(width: 12),
        // Time
        SizedBox(
          width: 50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text(
                '09:00',
                style: TextStyle(
                  color: AppTheme.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'AM',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border(
                left: BorderSide(color: AppTheme.primary, width: 4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildTag('DEEP WORK', AppTheme.primary),
                    const SizedBox(width: 6),
                    _buildTag('! HIGH', AppTheme.accentRose),
                    const Spacer(),
                    Icon(Icons.more_horiz,
                        color: Colors.white.withOpacity(0.4), size: 20),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Thesis Research',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Gather sources for chapter 3 an...',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          'JD',
                          style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 9,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.schedule,
                            color: AppTheme.textSecondary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '2h 00m',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingTask1() {
    return _buildTimelineTask(
      time: '11:30',
      period: 'AM',
      tag: 'HEALTH',
      tagColor: AppTheme.accentEmerald,
      title: 'Gym Session',
      subtitle: 'Upper body focus & cardio.',
      duration: '1h 15m',
      opacity: 1.0,
    );
  }

  Widget _buildUpcomingTask2() {
    return _buildTimelineTask(
      time: '01:00',
      period: 'PM',
      tag: 'PERSONAL',
      tagColor: AppTheme.accentAmber,
      title: 'Lunch with Sarah',
      subtitle: null,
      duration: '45m',
      location: 'Green Leaf Cafe',
      opacity: 0.9,
    );
  }

  Widget _buildUpcomingTask3() {
    return _buildTimelineTask(
      time: '02:00',
      period: 'PM',
      tag: 'WORK',
      tagColor: AppTheme.primary,
      title: 'Team Sync',
      subtitle: 'Weekly progress review on Zoom.',
      duration: '1h 00m',
      showAvatars: true,
      opacity: 0.8,
    );
  }

  Widget _buildTimelineTask({
    required String time,
    required String period,
    required String tag,
    required Color tagColor,
    required String title,
    String? subtitle,
    required String duration,
    String? location,
    bool showAvatars = false,
    double opacity = 1.0,
  }) {
    return Opacity(
      opacity: opacity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline
          Column(
            children: [
              Container(
                width: 2,
                height: 16,
                color: Colors.white.withOpacity(0.08),
              ),
              Container(
                width: 2,
                height: 100,
                color: Colors.white.withOpacity(0.08),
              ),
            ],
          ),
          const SizedBox(width: 12 + 5),
          // Time
          SizedBox(
            width: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  period,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Card
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.06)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTag(tag, tagColor),
                      Text(
                        duration,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  if (location != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            color: AppTheme.textSecondary, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          location,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (showAvatars) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildAvatar(AppTheme.accentBlue),
                        Transform.translate(
                          offset: const Offset(-8, 0),
                          child: _buildAvatar(AppTheme.accentPurple),
                        ),
                        Transform.translate(
                          offset: const Offset(-16, 0),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppTheme.surfaceDark, width: 2),
                            ),
                            child: const Center(
                              child: Text(
                                '+2',
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.surfaceDark, width: 2),
      ),
      child: Icon(Icons.person, color: color, size: 14),
    );
  }

  Widget _buildEmptySlot() {
    return Opacity(
      opacity: 0.5,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Container(
                width: 2,
                height: 20,
                color: Colors.white.withOpacity(0.08),
              ),
            ],
          ),
          const SizedBox(width: 17),
          SizedBox(
            width: 50,
            child: Text(
              '03:30',
              textAlign: TextAlign.end,
              style: TextStyle(
                color: Colors.white.withOpacity(0.4),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withOpacity(0.15),
                    style: BorderStyle.solid,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  style: BorderStyle.solid),
            ),
            child: Icon(Icons.add, color: Colors.white.withOpacity(0.4), size: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
