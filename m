From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lark-oapi: init at 1.3.6
Date: Mon, 25 Nov 2024 20:11:00 +0000
Message-ID: <355381.rc1857286533@nixpkgs.nixlore.dev>
In-Reply-To: <355381.patch.65622e274d2c@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev> <355381.patch.65622e274d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381#discussion_r1857286533
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  dontDisableStatic = true;
> +
> +  meta = {

You may want to add yourself as maintainer since your package is the only dependent.
