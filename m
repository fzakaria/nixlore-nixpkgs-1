From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Sat, 25 May 2024 03:06:06 +0000
Message-ID: <314395.rc1614292338@nixpkgs.nixlore.dev>
In-Reply-To: <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1614292338
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -1,114 +1,24 @@
> [...]
> -
> -    Replace "29" according to the version that you are testing.
> -
> -  - Read the nix build logs to check for anything unusual. (Obvious but underrated.)
> -
> -* Thanks for reading the documentation and your continued contribution.
> +* [Package Versioning Rationale](docs/VERSIONING.md)
> +* [Package Maintenance Documentation][docs/PKG_UPKEEP.md]

```suggestion
* [Package Maintenance Documentation](docs/PKG_UPKEEP.md)
```
