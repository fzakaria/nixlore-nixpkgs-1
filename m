From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catbox: init at 0.2.2
Date: Tue, 11 Feb 2025 20:49:41 +0000
Message-ID: <364887.rc1951582048@nixpkgs.nixlore.dev>
In-Reply-To: <364887.patch.45563684e3db@nixpkgs.nixlore.dev>
References: <364887@nixpkgs.nixlore.dev> <364887.patch.45563684e3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364887#discussion_r1951582048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catbox/package.nix b/pkgs/by-name/ca/catbox/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  ...

```suggestion
```
