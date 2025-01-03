From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: init at 5.8.0
Date: Fri, 03 Jan 2025 13:29:19 +0000
Message-ID: <357533.rc1901786368@nixpkgs.nixlore.dev>
In-Reply-To: <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
References: <357533@nixpkgs.nixlore.dev> <357533.patch.1766e85bdee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357533#discussion_r1901786368
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  makeWrapper,
> +  jdk17,
> +  which,
> +  coreutils,
> +  openssh,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
