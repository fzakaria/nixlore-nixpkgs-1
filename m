From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmitry: init at 1.3a-unstable-2020-06-22
Date: Fri, 09 Feb 2024 22:40:55 +0000
Message-ID: <287585.rc1484867084@nixpkgs.nixlore.dev>
In-Reply-To: <287585.patch.2d20430493d5@nixpkgs.nixlore.dev>
References: <287585@nixpkgs.nixlore.dev> <287585.patch.2d20430493d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287585#discussion_r1484867084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmitry/package.nix b/pkgs/by-name/dm/dmitry/package.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
