From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Sun, 17 Mar 2024 23:04:35 +0000
Message-ID: <279891.rc1527635927@nixpkgs.nixlore.dev>
In-Reply-To: <279891.patch.4cb5b43a566e@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.patch.4cb5b43a566e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1527635927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv, testers, rosa, go }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, rosa }:
```
