From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 07:59:57 +0000
Message-ID: <297218.rc1531640041@nixpkgs.nixlore.dev>
In-Reply-To: <297218.patch.0af07681f962@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev> <297218.patch.0af07681f962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#discussion_r1531640041
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -0,0 +1,4 @@
> +# Packges which have been deprecated or removed from cudaPackages
> +final: prev: {
> +

We can already move https://github.com/NixOS/nixpkgs/pull/281576/files#diff-cf3f1db251de36cc972110fb95dc6a23bb5ba917c3cc5949069d29ef18c8be05R63-R64 here then
