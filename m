From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonld-cli: init at 2.0.0
Date: Sun, 01 Dec 2024 22:06:57 +0000
Message-ID: <305378.rc1865030491@nixpkgs.nixlore.dev>
In-Reply-To: <305378.patch.e440dcfa56d8@nixpkgs.nixlore.dev>
References: <305378@nixpkgs.nixlore.dev> <305378.patch.e440dcfa56d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305378#discussion_r1865030491
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonld-cli/package.nix b/pkgs/by-name/js/jsonld-cli/package.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildNpmPackage, fetchFromGitHub }:

```suggestion
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
```
New formatter
