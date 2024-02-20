From: "sbatial" <sbatial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: Install shell completions.
Date: Tue, 20 Feb 2024 17:42:58 +0000
Message-ID: <289330.rc1496244642@nixpkgs.nixlore.dev>
In-Reply-To: <289330.rc1494622233@nixpkgs.nixlore.dev>
References: <289330@nixpkgs.nixlore.dev> <289330.rc1494622233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289330#discussion_r1496244642
X-GitHub-Login: sbatial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -26,10 +31,17 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>  
> -  buildInputs = [ curl ] ++ (if stdenv.isDarwin
> +  buildInputs = [ curl installShellFiles ] ++ (if stdenv.isDarwin

Done in ~~https://github.com/NixOS/nixpkgs/pull/289330/commits/b9c5c429f6d7169e48cf287cefd1afec57f38b18~~ https://github.com/NixOS/nixpkgs/pull/289330/commits/9f94cdd5f6ad0db714b84095e28027588edfb3b8
