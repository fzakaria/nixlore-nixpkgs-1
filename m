From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odiff: init at 3.2.0
Date: Fri, 07 Feb 2025 23:49:59 +0000
Message-ID: <358915.rc1947332916@nixpkgs.nixlore.dev>
In-Reply-To: <358915.patch.12cb65f7576f@nixpkgs.nixlore.dev>
References: <358915@nixpkgs.nixlore.dev> <358915.patch.12cb65f7576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358915#discussion_r1947332916
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odiff/core.nix b/pkgs/development/ocaml-modules/odiff/core.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dmtrKovalenko";
> +    repo = "odiff";
> +    rev = "v${version}";
> +    hash = "sha256-WCl0Ze2KglFvycr0sx8H/cHKb/Fx1cfDY/VKii7kK1I=";
> +  };
> +
> +  meta = with lib; {

remove with lib;
