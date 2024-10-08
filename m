From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Tue, 08 Oct 2024 16:01:13 +0000
Message-ID: <345260.rc1792145812@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#discussion_r1792145812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
> @@ -1,14 +1,14 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, gcc, postgresql, unstableGitUpdater }:
>  
>  stdenv.mkDerivation {
>  
>    pname = "pg_similarity";
> -  version = "1.0";
> +  version = "1.0-unstable-2021-01-12";
>    src = fetchFromGitHub {

```suggestion
  version = "1.0-unstable-2021-01-12";

  src = fetchFromGitHub {
```
