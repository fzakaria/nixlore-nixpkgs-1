From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Nearly unreadable text in some panels
Date: Mon, 01 Jul 2024 09:16:58 +0000
Message-ID: <323296.c2199645813@nixpkgs.nixlore.dev>
In-Reply-To: <323296@nixpkgs.nixlore.dev>
References: <323296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323296#issuecomment-2199645813
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't get your warning about color themes:

```
>>> machine.execute("env XDG_RUNTIME_DIR=$PWD DISPLAY=:0.0 kdenlive >&2 &")
(0, '')

>>> machine # QStandardPaths: wrong permissions on runtime directory /tmp, 0777 instead of 0700
machine # QStandardPaths: wrong permissions on runtime directory /tmp, 0777 instead of 0700
machine # Could not detect package type, probably default? App dir is "/nix/store/065kg8g9acxvf9fhzjdnkqh6wdcm9vyn-kdenlive-23.08.5/bin"
machine # No LADSPA plugins were found!
machine # 
machine # Check your LADSPA_PATH environment variable.
machine # profilePath from KdenliveSetting::mltPath:  "/nix/store/4f5x4xlsx6ylgw1fhwapmp14z1g6jc4z-mlt-7.24.0/share/mlt/profiles"                                                                                [F2] Menu - CPython 3.11.9 
machine # profilePath from appDir/../share:  "/nix/store/065kg8g9acxvf9fhzjdnkqh6wdcm9vyn-kdenlive-23.08.5/share/mlt-7/profiles"
machine # profilePath from build-time MLT_DATADIR:  "/nix/store/4f5x4xlsx6ylgw1fhwapmp14z1g6jc4z-mlt-7.24.0/share/mlt-7/profiles"
machine # meltPath from KdenliveSetting::meltPath:  "/nix/store/4f5x4xlsx6ylgw1fhwapmp14z1g6jc4z-mlt-7.24.0/bin/melt"
machine # plugin not available: "region"
machine # Empty metadata for  "glsl.manager"
machine # Empty metadata for  "telecide"
machine # plugin not available: "avfilter.acompressor"
```
