From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: build from source
Date: Sat, 18 May 2024 01:14:35 +0000
Message-ID: <312547.rc1605637398@nixpkgs.nixlore.dev>
In-Reply-To: <312547.patch.b9756872bd1a@nixpkgs.nixlore.dev>
References: <312547@nixpkgs.nixlore.dev> <312547.patch.b9756872bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312547#discussion_r1605637398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/apgdiff/default.nix b/pkgs/development/tools/database/apgdiff/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +, fetchFromGitHub
>  , jre
> +, makeWrapper
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +maven.buildMavenPackage rec {
>    version = "2.7.0";
>    pname = "apgdiff";

```suggestion
  pname = "apgdiff";
  version = "2.7.0";
```
