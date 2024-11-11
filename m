From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mighty-mike: init at 3.0.2-unstable
Date: Mon, 11 Nov 2024 14:16:16 +0000
Message-ID: <355139.rc1836738028@nixpkgs.nixlore.dev>
In-Reply-To: <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
References: <355139@nixpkgs.nixlore.dev> <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355139#discussion_r1836738028
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  cmake,
> +  makeWrapper,
> +  unstableGitUpdater,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mighty-mike";
> +  version = "3.0.2-unstable-2024-11-10";

```suggestion
  version = "3.0.2-unstable-2024-04-01";
```
Should match the commit date, not the pull request date
