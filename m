From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-psp: init at 0.2.8
Date: Sun, 11 May 2025 11:56:36 +0000
Message-ID: <406129.rc2083502667@nixpkgs.nixlore.dev>
In-Reply-To: <406129.patch.574ceced4a31@nixpkgs.nixlore.dev>
References: <406129@nixpkgs.nixlore.dev> <406129.patch.574ceced4a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406129#discussion_r2083502667
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-psp/package.nix b/pkgs/by-name/ca/cargo-psp/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  makeBinaryWrapper,

```suggestion
  makeBinaryWrapper,
  nix-update-script,
```
