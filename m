From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6-unstable-2018-01-17
Date: Fri, 08 Aug 2025 05:52:36 +0000
Message-ID: <412148.rc2261998796@nixpkgs.nixlore.dev>
In-Reply-To: <412148.patch.385e21474011@nixpkgs.nixlore.dev>
References: <412148@nixpkgs.nixlore.dev> <412148.patch.385e21474011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412148#discussion_r2261998796
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  autoreconfHook,
> +}:
> +stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation {
```
