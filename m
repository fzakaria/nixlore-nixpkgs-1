From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srgn: init at 0.12.0
Date: Thu, 02 May 2024 04:30:40 +0000
Message-ID: <308346.rc1587047915@nixpkgs.nixlore.dev>
In-Reply-To: <308346.patch.abe7e6ea0342@nixpkgs.nixlore.dev>
References: <308346@nixpkgs.nixlore.dev> <308346.patch.abe7e6ea0342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308346#discussion_r1587047915
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +, lib
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "srgn";
> +  version = "0.12.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.12.0";
  
  src = fetchFromGitHub {
```
