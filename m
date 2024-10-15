From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokrazy: unstable-2023-08-12 -> 0-unstable-2024-09-27
Date: Tue, 15 Oct 2024 11:35:22 +0000
Message-ID: <348729.rc1800996325@nixpkgs.nixlore.dev>
In-Reply-To: <348729.patch.d03988fc725e@nixpkgs.nixlore.dev>
References: <348729@nixpkgs.nixlore.dev> <348729.patch.d03988fc725e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348729#discussion_r1800996325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/gokrazy/default.nix b/pkgs/development/misc/gokrazy/default.nix
> @@ -1,19 +1,27 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
>  
>  buildGoModule rec {
>    pname = "gokrazy";
> -  version = "unstable-2023-08-12";
> +  version = "unstable-2024-09-27";

```suggestion
  version = "0-unstable-2024-09-27";
```
This is the new convention for unstable versions.
