From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 14:36:16 +0000
Message-ID: <298665.rc1615215993@nixpkgs.nixlore.dev>
In-Reply-To: <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.patch.984b45c60921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615215993
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
> @@ -0,0 +1,49 @@
> +deps@{ formats, lib, lychee, stdenv, writeShellApplication }:
> +let
> +
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
> +  # or doc/builders/testers.chapter.md
> +  lycheeLinkCheck = {
> +    site,
> +    remapUrl ? null,

```suggestion
```
