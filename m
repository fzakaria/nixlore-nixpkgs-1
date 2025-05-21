From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: clean up dependencies, don't use applyPatches
Date: Wed, 21 May 2025 08:51:33 +0000
Message-ID: <407775.rc2099741451@nixpkgs.nixlore.dev>
In-Reply-To: <407775.rc2098435800@nixpkgs.nixlore.dev>
References: <407775@nixpkgs.nixlore.dev> <407775.rc2098435800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407775#discussion_r2099741451
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -42,16 +40,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Martichou";
> +    repo = "rquickshare";
> +    tag = "v${version}";
> +    hash = "sha256-DZdzk0wqKhVa51PgQf8UsAY6EbGKvRIGru71Z8rvrwA=";
>    };
>  
> +  patches = [ ./fix-pnpm-outdated-lockfile.patch ];

Thanks for the explanation! 4 comments is a limit for my "bikeshedding about a thing I don't care", so count this one as resolved
