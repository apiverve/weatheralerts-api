/// Response models for the Weather Alerts API.

/// API Response wrapper.
class WeatheralertsResponse {
  final String status;
  final dynamic error;
  final WeatheralertsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WeatheralertsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WeatheralertsResponse.fromJson(Map<String, dynamic> json) => WeatheralertsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WeatheralertsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Weather Alerts API.

class WeatheralertsData {
  WeatheralertsDataLocation? location;
  num? count;
  String? highestSeverity;
  List<WeatheralertsDataAlertsItem>? alerts;

  WeatheralertsData({
    this.location,
    this.count,
    this.highestSeverity,
    this.alerts,
  });

  factory WeatheralertsData.fromJson(Map<String, dynamic> json) => WeatheralertsData(
      location: json['location'] != null ? WeatheralertsDataLocation.fromJson(json['location']) : null,
      count: json['count'],
      highestSeverity: json['highestSeverity'],
      alerts: (json['alerts'] as List?)?.map((e) => WeatheralertsDataAlertsItem.fromJson(e)).toList(),
    );
}

class WeatheralertsDataLocation {
  String? state;

  WeatheralertsDataLocation({
    this.state,
  });

  factory WeatheralertsDataLocation.fromJson(Map<String, dynamic> json) => WeatheralertsDataLocation(
      state: json['state'],
    );
}

class WeatheralertsDataAlertsItem {
  String? id;
  String? event;
  String? headline;
  String? summary;
  String? severity;
  String? urgency;
  String? certainty;
  String? response;
  String? messageType;
  String? area;
  String? issuedBy;
  String? sent;
  String? onset;
  String? expires;
  String? ends;
  String? description;
  String? instruction;
  WeatheralertsDataAlertsItemGeometry? geometry;

  WeatheralertsDataAlertsItem({
    this.id,
    this.event,
    this.headline,
    this.summary,
    this.severity,
    this.urgency,
    this.certainty,
    this.response,
    this.messageType,
    this.area,
    this.issuedBy,
    this.sent,
    this.onset,
    this.expires,
    this.ends,
    this.description,
    this.instruction,
    this.geometry,
  });

  factory WeatheralertsDataAlertsItem.fromJson(Map<String, dynamic> json) => WeatheralertsDataAlertsItem(
      id: json['id'],
      event: json['event'],
      headline: json['headline'],
      summary: json['summary'],
      severity: json['severity'],
      urgency: json['urgency'],
      certainty: json['certainty'],
      response: json['response'],
      messageType: json['messageType'],
      area: json['area'],
      issuedBy: json['issuedBy'],
      sent: json['sent'],
      onset: json['onset'],
      expires: json['expires'],
      ends: json['ends'],
      description: json['description'],
      instruction: json['instruction'],
      geometry: json['geometry'] != null ? WeatheralertsDataAlertsItemGeometry.fromJson(json['geometry']) : null,
    );
}

class WeatheralertsDataAlertsItemGeometry {
  String? type;
  List<List<List<num>>>? coordinates;

  WeatheralertsDataAlertsItemGeometry({
    this.type,
    this.coordinates,
  });

  factory WeatheralertsDataAlertsItemGeometry.fromJson(Map<String, dynamic> json) => WeatheralertsDataAlertsItemGeometry(
      type: json['type'],
      coordinates: json['coordinates'] == null ? null : (json['coordinates'] as List).map((e0) => (e0 as List).map((e1) => (e1 as List).map((e2) => e2 as num).toList()).toList()).toList(),
    );
}

class WeatheralertsRequest {
  double? lat;
  double? lon;
  String? state;

  WeatheralertsRequest({
    this.lat,
    this.lon,
    this.state,
  });

  Map<String, dynamic> toJson() => {
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (state != null) 'state': state,
    };
}
