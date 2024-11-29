From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thtk: init at 12-unstable-2025-05-06
Date: Fri, 29 Nov 2024 22:39:57 +0000
Message-ID: <360147.rc1863975109@nixpkgs.nixlore.dev>
In-Reply-To: <360147.patch.eaf6b8d11099@nixpkgs.nixlore.dev>
References: <360147@nixpkgs.nixlore.dev> <360147.patch.eaf6b8d11099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360147#discussion_r1863975109
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thtk/package.nix b/pkgs/by-name/th/thtk/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  unstableGitUpdater,
> +}:
> +let
> +  thtypes = fetchFromGitHub {
> +    owner = "thpatch";
> +    repo = "thtypes";
> +    rev = "29ed7d6e1db555ad15fd29edcc0763754ad5b764";
> +    sha256 = "sha256-j3lrToLuS7SbzzdL3/8uB0nL1z04GtmfmKIC/v37jwI=";

`hash = `
