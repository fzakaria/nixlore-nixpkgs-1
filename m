From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Mon, 24 Jun 2024 16:41:12 +0000
Message-ID: <317242.rc1651329884@nixpkgs.nixlore.dev>
In-Reply-To: <317242.rc1649932894@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.rc1649932894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1651329884
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, lib
> +, makeDesktopItem
> +, writeScriptBin
> +, electronAppName ? "Antimatter Dimensions"
> +}:
> +
> +let
> + dummyElectronApp = ./app.js;

build of the project doesn't provide app.js, only index.html as entry point. app.js here is used to change the directory where data is stored.
if you know another way to change the electron application name, like with environment variables, I am happy to use it.
