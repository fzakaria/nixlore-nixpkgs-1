From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr: add optional grpc support via grpcSupport parameter
Date: Wed, 15 Jan 2025 19:20:51 +0000
Message-ID: <373865.rc1917221803@nixpkgs.nixlore.dev>
In-Reply-To: <373865.rc1916606553@nixpkgs.nixlore.dev>
References: <373865@nixpkgs.nixlore.dev> <373865.rc1916606553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373865#discussion_r1917221803
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -44,6 +47,7 @@
>  , irdpSupport ? true
>  , routeReplacementSupport ? true
>  , mgmtdSupport ? true
> +, grpcSupport ? true

I agree; will squash a fixup into the `init` commit.
