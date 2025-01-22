From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mongodb: add support for mongodb-ce package
Date: Wed, 22 Jan 2025 19:50:30 +0000
Message-ID: <375587.rc1925879892@nixpkgs.nixlore.dev>
In-Reply-To: <375587.rc1924377739@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev> <375587.rc1924377739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587#discussion_r1925879892
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
> @@ -12,6 +12,7 @@
>    nix-update,
>    gitMinimal,
>    pup,
> +  nixosTests,

Thank you, it's perfect.
