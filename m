From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 10 May 2026 19:58:01 +0000
Message-ID: <423945.rc3215431175@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2658703486@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2658703486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r3215431175
X-GitHub-Login: alejo7797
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

I'm not entirely sure to be honest. I'm happy as long as this PR gets merged.
