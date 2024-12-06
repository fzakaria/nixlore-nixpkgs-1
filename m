From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kopia: add shell completion scripts
Date: Fri, 06 Dec 2024 05:15:33 +0000
Message-ID: <360216.rc1872619960@nixpkgs.nixlore.dev>
In-Reply-To: <360216.patch.c2ef9474675e@nixpkgs.nixlore.dev>
References: <360216@nixpkgs.nixlore.dev> <360216.patch.c2ef9474675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360216#discussion_r1872619960
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoModule, fetchFromGitHub, gitUpdater, testers, kopia }:
> +{ lib, buildGoModule, fetchFromGitHub, gitUpdater, installShellFiles, testers, kopia }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, gitUpdater, installShellFiles, stdenv, testers, kopia }:
```
