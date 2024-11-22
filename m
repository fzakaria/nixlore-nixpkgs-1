From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] new python package spectra: init at 0.0.11
Date: Fri, 22 Nov 2024 10:09:04 +0000
Message-ID: <347979.rc1853669651@nixpkgs.nixlore.dev>
In-Reply-To: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev> <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979#discussion_r1853669651
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = bustools;
> +    command = "bustools version";
> +  };
> +
> +  meta = {
> +    description = "bustools is a program for manipulating BUS files for single cell RNA-Seq datasets";

```suggestion
    description = "Program for manipulating BUS files for single cell RNA-Seq datasets";
```
