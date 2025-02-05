From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Wed, 05 Feb 2025 08:22:14 +0000
Message-ID: <379534.rc1942426014@nixpkgs.nixlore.dev>
In-Reply-To: <379534.patch.4ae1ffa3ed1e@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev> <379534.patch.4ae1ffa3ed1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#discussion_r1942426014
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
> @@ -46,5 +46,7 @@ deployAndroidPackage {
>      ${postInstall}
>    '';
>  
> +  passthru.updateScript = ./update.sh;

I still have to test with this a little more, hence this being a draft.
