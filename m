From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ase: fix darwin build
Date: Thu, 06 Jun 2024 12:14:04 +0000
Message-ID: <317726.rc1629415127@nixpkgs.nixlore.dev>
In-Reply-To: <317726.patch.0a0534b46b77@nixpkgs.nixlore.dev>
References: <317726@nixpkgs.nixlore.dev> <317726.patch.0a0534b46b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317726#discussion_r1629415127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -37,6 +38,7 @@ buildPythonPackage rec {
>      flask
>      pillow
>      psycopg2

```suggestion
    psycopg2
  ] ++ lib.optionals stdenv.isDarwin [
```
