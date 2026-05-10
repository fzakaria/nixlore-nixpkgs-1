From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 10 May 2026 19:53:26 +0000
Message-ID: <423945.rc3215425377@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2658703486@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2658703486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r3215425377
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  highDim ? false, # whether or not to include triangulations of dimension 9-15
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "regina-normal";
> +  version = "7.4.1";
> +
> +  # Signed source tarball

I think some files are not included in the release. But what is the benefit of using `fetchFromGitHub` anyway?
