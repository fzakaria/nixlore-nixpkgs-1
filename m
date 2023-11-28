From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Tue, 28 Nov 2023 22:36:40 +0000
Message-ID: <269444.rc1408501560@nixpkgs.nixlore.dev>
In-Reply-To: <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1408501560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -1,57 +1,52 @@
> [...]
>  , gitUpdater
> +,
>  }:
> -
> -assert lib.versionAtLeast mlt.version "6.24.0";
> -
> -mkDerivation rec {
> +assert lib.versionAtLeast mlt.version "7.18.0";

I think we can remove this, we are probably not downgrading malt.
