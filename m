From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliae: init at 0.22.1
Date: Mon, 02 Sep 2024 22:37:12 +0000
Message-ID: <339118.rc1741272198@nixpkgs.nixlore.dev>
In-Reply-To: <339118.patch.4ed45e0921f8@nixpkgs.nixlore.dev>
References: <339118@nixpkgs.nixlore.dev> <339118.patch.4ed45e0921f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339118#discussion_r1741272198
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliae/package.nix b/pkgs/by-name/al/aliae/package.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:

```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
```
