From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: fixes for strictDeps = true
Date: Mon, 25 Nov 2024 16:24:09 +0000
Message-ID: <355844.rc1856908775@nixpkgs.nixlore.dev>
In-Reply-To: <355844.patch.12836c78ba01@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev> <355844.patch.12836c78ba01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844#discussion_r1856908775
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix

Cherry-picked 12836c78ba011e974c596bea0e433e0eb2073ce9 against master and build `python311Packages.dbus-python`, `python312Packages.dbus-python`, and `python313Packages.dbus-python`.
