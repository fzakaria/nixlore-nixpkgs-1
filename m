From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_akkoma:_3.14.1_=E2=86=92_3.15.1?=
Date: Thu, 13 Feb 2025 16:56:26 +0000
Message-ID: <381201.rc1954883213@nixpkgs.nixlore.dev>
In-Reply-To: <381201.patch.7dd06fbb0419@nixpkgs.nixlore.dev>
References: <381201@nixpkgs.nixlore.dev> <381201.patch.7dd06fbb0419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381201#discussion_r1954883213
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -1,13 +1,14 @@
> [...]
> +  lib,
> +  beamPackages,
> +  fetchFromGitea,
> +  cmake,
> +  file,
> +  nixosTests,
> +  nix-update-script,
> +  ...

Packages should not accept extraneous arguments.

```suggestion
```
