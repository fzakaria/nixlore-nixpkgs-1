From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: fix build for ca-derivations
Date: Tue, 22 Oct 2024 04:03:49 +0000
Message-ID: <350137.c2428182061@nixpkgs.nixlore.dev>
In-Reply-To: <350137@nixpkgs.nixlore.dev>
References: <350137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350137#issuecomment-2428182061
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:fast_forward: 2 packages marked as broken and skipped:

- collectd
- domoticz

:white_check_mark: 10 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- driftnet
- libwebsockets
- libwebsockets.dev
- mosquitto
- mosquitto.dev
- mosquitto.lib
- ttyd
- ttyd.man
- vhs

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

chickenPackages_5.chickenEggs.mosquitto-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘chickenPackages_5.chickenEggs.mosquitto-aarch64-darwin’ attribute.

driftnet-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘driftnet-aarch64-darwin’ attribute.

libwebsockets-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘libwebsockets-aarch64-darwin’ attribute.

libwebsockets.dev-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘libwebsockets.dev-aarch64-darwin’ attribute.

mosquitto-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘mosquitto-aarch64-darwin’ attribute.

mosquitto.dev-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘mosquitto.dev-aarch64-darwin’ attribute.

mosquitto.lib-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘mosquitto.lib-aarch64-darwin’ attribute.

ttyd-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘ttyd-aarch64-darwin’ attribute.

ttyd.man-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘ttyd.man-aarch64-darwin’ attribute.

vhs-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/cgfnwf43hadg7y5asj9a9xln9bzk567b-nixpkgs’ do not contain ‘vhs-aarch64-darwin’ attribute.
