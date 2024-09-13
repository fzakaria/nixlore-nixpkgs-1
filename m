From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Fri, 13 Sep 2024 12:42:52 +0000
Message-ID: <331150.c2348870087@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2348870087
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean we should be retaining old versions we've packaged to allow users to pin a version they use (`pkgs.nexusmods-app-0.4.1` & `pkgs.nexusmods-app-0.6.0`)? Or should we simply ask users to deal with all this themselves, until things stabilize upstream? Perhaps add some user-guides to the nixos wiki...

Having fixed versions is unnecessary imo, if people want to fix versions they can override the package to use older versions or "vendor" the older version into their config.
