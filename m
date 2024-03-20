From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font.
Date: Wed, 20 Mar 2024 13:42:26 +0000
Message-ID: <272334.c2009597553@nixpkgs.nixlore.dev>
In-Reply-To: <272334@nixpkgs.nixlore.dev>
References: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334#issuecomment-2009597553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following bits of config I think I should be able to reproduce your issue, but I can't.

Using esphome 2024.2.0 from nixpkgs master.

```yaml
# wifi, captive_portal, logger, time, api, web_sever, ota included

esphome:
  name: esp32-s3-box-3
  friendly_name: ESP32 S3 Box 3
  name_add_mac_suffix: false

packages:
  esphome.voice-assistant: github://esphome/firmware/wake-word-voice-assistant/esp32-s3-box-3.yaml@main
```

[Full build log](https://gist.github.com/mweinelt/d623175a2ddb26b1b4b3254d512db579)
