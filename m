From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syndicate-server: 0.48.0 -> 0.50.1
Date: Mon, 03 Mar 2025 23:34:53 +0000
Message-ID: <382893.rc1978386779@nixpkgs.nixlore.dev>
In-Reply-To: <382893.patch.c93877ecb0d4@nixpkgs.nixlore.dev>
References: <382893@nixpkgs.nixlore.dev> <382893.patch.c93877ecb0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382893#discussion_r1978386779
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syndicate-server/package.nix b/pkgs/by-name/sy/syndicate-server/package.nix
> @@ -27,6 +27,7 @@ rustPlatform.buildRustPackage rec {
>  
>    RUSTC_BOOTSTRAP = 1;
>  
> +  doCheck = false;

Please add a comment explaining why checks are disabled
