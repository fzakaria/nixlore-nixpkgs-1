From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-httpx: 0.27.0 -> 0.30.0
Date: Sat, 24 Feb 2024 09:33:16 +0000
Message-ID: <290797.c1962310924@nixpkgs.nixlore.dev>
In-Reply-To: <290797@nixpkgs.nixlore.dev>
References: <290797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290797#issuecomment-1962310924
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- odoo
- odoo.dist
- odoo15
- odoo15.dist
- python311Packages.sunpy
- python311Packages.sunpy.dist

  135 packages built:

- certbot-full
- frigate
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.aranet
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bthome
- home-assistant-component-tests.denonavr
- home-assistant-component-tests.devolo_home_network
- home-assistant-component-tests.discovergy
- home-assistant-component-tests.dormakaba_dkey
- home-assistant-component-tests.eufylife_ble
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.gardena_bluetooth
- home-assistant-component-tests.glances
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.ld2410_ble
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.luftdaten
- home-assistant-component-tests.moat
- home-assistant-component-tests.mopeka
- home-assistant-component-tests.onvif
- home-assistant-component-tests.oralb
- home-assistant-component-tests.private_ble_device
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.rmvtransport
- home-assistant-component-tests.ruuvi_gateway
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.snooz
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.totalconnect
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- lexicon (python311Packages.dns-lexicon)
- lexicon.dist (python311Packages.dns-lexicon.dist)
- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- paperless-ngx
- python311Packages.aiocurrencylayer
- python311Packages.aiocurrencylayer.dist
- python311Packages.aioruuvigateway
- python311Packages.aioruuvigateway.dist
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-ovh.dist
- python311Packages.denonavr
- python311Packages.denonavr.dist
- python311Packages.devolo-plc-api
- python311Packages.devolo-plc-api.dist
- python311Packages.elmax
- python311Packages.elmax.dist
- python311Packages.glances-api
- python311Packages.glances-api.dist
- python311Packages.httpx-auth
- python311Packages.httpx-auth.dist
- python311Packages.iceportal
- python311Packages.iceportal.dist
- python311Packages.intellifire4py
- python311Packages.intellifire4py.dist
- python311Packages.luftdaten
- python311Packages.luftdaten.dist
- python311Packages.netdata
- python311Packages.netdata.dist
- python311Packages.notifications-android-tv
- python311Packages.notifications-android-tv.dist
- python311Packages.onvif-zeep
- python311Packages.onvif-zeep-async
- python311Packages.onvif-zeep-async.dist
- python311Packages.onvif-zeep.dist
- python311Packages.pydiscovergy
- python311Packages.pydiscovergy.dist
- python311Packages.pyrmvtransport
- python311Packages.pyrmvtransport.dist
- python311Packages.pytest-httpx
- python311Packages.pytest-httpx.dist
- python311Packages.simple-salesforce
- python311Packages.simple-salesforce.dist
- python311Packages.softlayer
- python311Packages.softlayer.dist
- python311Packages.total-connect-client
- python311Packages.total-connect-client.dist
- python311Packages.zeep
- python311Packages.zeep.dist
- python312Packages.aiocurrencylayer
- python312Packages.aiocurrencylayer.dist
- python312Packages.aioruuvigateway
- python312Packages.aioruuvigateway.dist
- python312Packages.denonavr
- python312Packages.denonavr.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.elmax
- python312Packages.elmax.dist
- python312Packages.glances-api
- python312Packages.glances-api.dist
- python312Packages.httpx-auth
- python312Packages.httpx-auth.dist
- python312Packages.iceportal
- python312Packages.iceportal.dist
- python312Packages.intellifire4py
- python312Packages.intellifire4py.dist
- python312Packages.luftdaten
- python312Packages.luftdaten.dist
- python312Packages.netdata
- python312Packages.netdata.dist
- python312Packages.notifications-android-tv
- python312Packages.notifications-android-tv.dist
- python312Packages.onvif-zeep
- python312Packages.onvif-zeep-async
- python312Packages.onvif-zeep-async.dist
- python312Packages.onvif-zeep.dist
- python312Packages.pydiscovergy
- python312Packages.pydiscovergy.dist
- python312Packages.pyrmvtransport
- python312Packages.pyrmvtransport.dist
- python312Packages.pytest-httpx
- python312Packages.pytest-httpx.dist
- python312Packages.simple-salesforce
- python312Packages.simple-salesforce.dist
- python312Packages.total-connect-client
- python312Packages.total-connect-client.dist
- python312Packages.zeep
- python312Packages.zeep.dist
