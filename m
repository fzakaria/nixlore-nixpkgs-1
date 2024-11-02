From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] The OracleJDK Dehaunting
Date: Sat, 02 Nov 2024 08:47:39 +0000
Message-ID: <353043.rc1826528473@nixpkgs.nixlore.dev>
In-Reply-To: <353043.rc1826498551@nixpkgs.nixlore.dev>
References: <353043@nixpkgs.nixlore.dev> <353043.rc1826498551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353043#discussion_r1826528473
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ oraclejre ];
> +  buildInputs = [ jre8 ];

I could sometime next week but have to say that I haven't used docear in 4 years.
