From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: import few fixes from PRs
Date: Sat, 11 Nov 2023 19:30:55 +0000
Message-ID: <266554.rc1390275341@nixpkgs.nixlore.dev>
In-Reply-To: <266554.rc1390273228@nixpkgs.nixlore.dev>
References: <266554@nixpkgs.nixlore.dev> <266554.rc1390273228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266554#discussion_r1390275341
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microbin/default.nix b/pkgs/servers/microbin/default.nix
> @@ -1,11 +1,13 @@
> [...]
> +, lib
>  , oniguruma
>  , openssl
> +, pkg-config
> +, rustPlatform
>  , stdenv
> -, darwin
> +, noPatches ? false

ok then, thanks, I'll get rid of that switch
