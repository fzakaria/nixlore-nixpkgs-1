From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 15 Mar 2025 03:24:07 +0000
Message-ID: <389975.rc1996543213@nixpkgs.nixlore.dev>
In-Reply-To: <389975.patch.118643975975@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.patch.118643975975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r1996543213
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  pkgs,
> +  python3,

```suggestion
  python3Packages,
```
Usually, Python packages use `python3Packages` instead of `python3.pkgs`.
