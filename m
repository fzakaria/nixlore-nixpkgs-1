From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildHomeAssistantComponent: fix output dirname with manifest in repo root
Date: Tue, 31 Dec 2024 15:27:21 +0000
Message-ID: <369696.c2566535767@nixpkgs.nixlore.dev>
In-Reply-To: <369696@nixpkgs.nixlore.dev>
References: <369696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369696#issuecomment-2566535767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages look fine.

```
custom_components/adaptive_lighting/manifest.json
custom_components/alarmo/manifest.json
custom_components/auth_header/manifest.json
custom_components/average/manifest.json
custom_components/awtrix_notification/manifest.json
custom_components/better_thermostat/manifest.json
custom_components/bodymiscale/manifest.json
custom_components/climate_group/manifest.json
custom_components/daikin_onecta/manifest.json
custom_components/dwd/manifest.json
custom_components/elevenlabs_tts/manifest.json
custom_components/emporia_vue/manifest.json
custom_components/epex_spot/manifest.json
custom_components/frigate/manifest.json
custom_components/garmin_connect/manifest.json
custom_components/govee_lan/manifest.json
custom_components/gpio/manifest.json
custom_components/homematicip_local/manifest.json
custom_components/indego/manifest.json
custom_components/local_luftdaten/manifest.json
custom_components/localtuya/manifest.json
custom_components/mass/manifest.json
custom_components/midea_dehumidifier_lan/manifest.json
custom_components/midea_ac/manifest.json
custom_components/midea_ac_lan/manifest.json
custom_components/miele/manifest.json
custom_components/moonraker/manifest.json
custom_components/nest_protect/manifest.json
custom_components/ntfy/manifest.json
custom_components/omnik_inverter/manifest.json
custom_components/philips_airpurifier_coap/manifest.json
custom_components/prometheus_sensor/manifest.json
custom_components/samsungtv_smart/manifest.json
custom_components/sensi/manifest.json
custom_components/smartir/manifest.json
custom_components/smartthinq_sensors/manifest.json
custom_components/solax_modbus/manifest.json
custom_components/solis/manifest.json
custom_components/somweb/manifest.json
custom_components/spook/integrations/spook_inverse/manifest.json
custom_components/spook/manifest.json
custom_components/systemair/manifest.json
custom_components/tuya_local/manifest.json
custom_components/volkswagen_we_connect_id/manifest.json
custom_components/volkswagencarnet/manifest.json
custom_components/waste_collection_schedule/manifest.json
custom_components/xiaomi_gateway3/manifest.json
custom_components/xiaomi_miot/manifest.json
custom_components/samsung_soundbar/manifest.json
```
