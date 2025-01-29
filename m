From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Wed, 29 Jan 2025 20:38:11 +0000
Message-ID: <377113.rc1934549318@nixpkgs.nixlore.dev>
In-Reply-To: <377113.rc1934494731@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev> <377113.rc1934494731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113#discussion_r1934549318
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  udev,
> +  opencv,
> +  llvmPackages,
> +  clang,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tuicam";
> +  version = "0.0.1";

You can just rebase your commit and change the PR title to "tuicam: init at 0.0.2"
