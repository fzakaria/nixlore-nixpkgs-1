From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Wed, 03 Jul 2024 20:14:26 +0000
Message-ID: <320806.rc1664723928@nixpkgs.nixlore.dev>
In-Reply-To: <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev> <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r1664723928
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "playdate-sdk";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://download.panic.com/playdate_sdk/Linux/PlaydateSDK-${version}.tar.gz";

I haven't seems elsewhere use this variable.

BC you have use rec, it's unnecessary to declaim this variables in let.
