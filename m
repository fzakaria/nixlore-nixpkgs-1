From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Sat, 30 Mar 2024 17:12:08 +0000
Message-ID: <297218.rc1545463504@nixpkgs.nixlore.dev>
In-Reply-To: <297218.rc1531640041@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev> <297218.rc1531640041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#discussion_r1545463504
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -0,0 +1,4 @@
> +# Packges which have been deprecated or removed from cudaPackages
> +final: prev: {
> +

not until all references to it have been pruned.
