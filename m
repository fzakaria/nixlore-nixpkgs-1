From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapserver: add a passthru.updateScript and update to 8.2.2
Date: Tue, 08 Oct 2024 07:23:32 +0000
Message-ID: <344208.rc1791338440@nixpkgs.nixlore.dev>
In-Reply-To: <344208.patch.fb4013e85eb8@nixpkgs.nixlore.dev>
References: <344208@nixpkgs.nixlore.dev> <344208.patch.fb4013e85eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344208#discussion_r1791338440
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
> @@ -2,6 +2,9 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  writeScript,
> +  common-updater-scripts,
> +  coreutils,

Alphabetical re-ordering + remove `coreutils` which doesn't look to be used/needed.

```suggestion
  lib,
  stdenv,
  common-updater-scripts,
  fetchFromGitHub,
  writeScript,
```
