From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sun, 07 Jul 2024 04:34:28 +0000
Message-ID: <316526.rc1667605110@nixpkgs.nixlore.dev>
In-Reply-To: <316526.patch.156fe9a8981b@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev> <316526.patch.156fe9a8981b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#discussion_r1667605110
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  stdenv,

`stdenv` is unnecessary for `gpauth`.
