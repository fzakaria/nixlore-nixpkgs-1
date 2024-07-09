From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.ssort: init at 0.13.0
Date: Tue, 09 Jul 2024 10:27:44 +0000
Message-ID: <324722.rc1670229899@nixpkgs.nixlore.dev>
In-Reply-To: <324722.patch.df414b912eca@nixpkgs.nixlore.dev>
References: <324722@nixpkgs.nixlore.dev> <324722.patch.df414b912eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324722#discussion_r1670229899
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, setuptools, pathspec, }:

```suggestion
{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  setuptools,
  pathspec,
}:
```
