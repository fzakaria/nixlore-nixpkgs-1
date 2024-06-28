From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 01:08:19 +0000
Message-ID: <321649.rc1657977670@nixpkgs.nixlore.dev>
In-Reply-To: <321649.patch.24e4ca086430@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.patch.24e4ca086430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1657977670
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -R $src $out
> +
> +    cp -T $src/hosts $ads
> +
> +    cp -T $src/alternates/fakenews-only/hosts $fakenews
> +    cp -T $src/alternates/gambling-only/hosts $gambling
> +    cp -T $src/alternates/porn-only/hosts $porn
> +    cp -T $src/alternates/social-only/hosts $social

Maybe `install -Dm644`?
