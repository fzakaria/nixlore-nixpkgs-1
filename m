From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 14:24:15 +0000
Message-ID: <330069.rc1693170041@nixpkgs.nixlore.dev>
In-Reply-To: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693170041
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
> @@ -48,6 +48,8 @@
>    '';
>    bootstrap-tools = tar-all "bootstrap-tools.tar.xz" (
>      with pkgs;
> +    # SYNCME: this version number must be synced with the one in default.nix
> +    let llvmPackages = llvmPackages_18; in

I'm surprised this is needed?
