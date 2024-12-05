From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Thu, 05 Dec 2024 11:17:41 +0000
Message-ID: <338769.rc1871187877@nixpkgs.nixlore.dev>
In-Reply-To: <338769.rc1869998996@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev> <338769.rc1869998996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#discussion_r1871187877
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  rustpkgs = callPackages ./rustpkgs.nix { inherit rootSrc; };
> +in
> +stdenv.mkDerivation {
> +  pname = "iEDA";
> +  version = "0-unstable-2024-10-11";
> +
> +  src = rootSrc;
> +

Good catch! Didn't notice that.
