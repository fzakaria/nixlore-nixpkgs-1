From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: fix build for ca-derivations
Date: Tue, 22 Oct 2024 04:03:31 +0000
Message-ID: <350137.c2428181792@nixpkgs.nixlore.dev>
In-Reply-To: <350137@nixpkgs.nixlore.dev>
References: <350137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350137#issuecomment-2428181792
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

  2 packages failed to build and already failed to build on hydra master:

- janus-gateway: log was empty
- ustreamer: log was empty

:white_check_mark: 20 packages built:

- ardour
- ardour_7
- chickenPackages_5.chickenEggs.mosquitto
- collectd
- domoticz
- driftnet
- ebusd
- guacamole-server
- kismet
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- owntracks-recorder
- seafile-client
- seafile-shared
- ttyd
- ttyd.man
- vhs
