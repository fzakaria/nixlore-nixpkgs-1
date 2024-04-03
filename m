From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: unbreak by incorporating a contributed patch
Date: Wed, 03 Apr 2024 18:36:40 +0000
Message-ID: <283803.rc1550269056@nixpkgs.nixlore.dev>
In-Reply-To: <283803.patch.5a22aa274bf6@nixpkgs.nixlore.dev>
References: <283803@nixpkgs.nixlore.dev> <283803.patch.5a22aa274bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283803#discussion_r1550269056
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googler/default.nix b/pkgs/applications/misc/googler/default.nix
> @@ -1,16 +1,23 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "jarun";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PgWg396AQ15CAnfTXGDpSg1UXx7mNCtknEjJd/KV4MU=";
> +    rev = "f55837974ae0566acd8125f59f5948be20e03b41";
> +    sha256 = "sha256-kvN4i9faD82NL6e20tfIedjQsDburlLFYawQMZDmhCA=";
>    };

Seems like there is a slightly more maintained fork at https://github.com/oksiquatzel/googler, which had a few more releases. Maybe the latest release over there works without a new patch?
