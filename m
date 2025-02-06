From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Thu, 06 Feb 2025 09:24:30 +0000
Message-ID: <348184.rc1944383897@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1944383897
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "git-blame-someone-else";
> +  version = "0-unstable-6-13-2018";

```suggestion
  version = "0-unstable-2018-06-13";
```
