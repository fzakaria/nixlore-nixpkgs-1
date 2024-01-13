From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Keyd application mapping
Date: Sat, 13 Jan 2024 11:25:46 +0000
Message-ID: <279348.rc1451462413@nixpkgs.nixlore.dev>
In-Reply-To: <279348.patch.10e7bfc6a91e@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev> <279348.patch.10e7bfc6a91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348#discussion_r1451462413
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -57,13 +62,15 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [ systemd ];
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +
>    enableParallelBuilding = true;
>  
>    # post-2.4.2 may need this to unbreak the test
>    # makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];

outdated comment
