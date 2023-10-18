From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemoji: init at 0.3.0
Date: Wed, 18 Oct 2023 15:17:35 +0000
Message-ID: <261852.rc1364072356@nixpkgs.nixlore.dev>
In-Reply-To: <261852.r1685390504@nixpkgs.nixlore.dev>
References: <261852@nixpkgs.nixlore.dev> <261852.r1685390504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261852#discussion_r1364072356
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemoji/default.nix b/pkgs/applications/misc/bemoji/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
