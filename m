From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-go-grpc: adopt
Date: Sat, 21 Dec 2024 16:36:12 +0000
Message-ID: <365488.rc1894654965@nixpkgs.nixlore.dev>
In-Reply-To: <365488.patch.b79f3cd3580c@nixpkgs.nixlore.dev>
References: <365488@nixpkgs.nixlore.dev> <365488.patch.b79f3cd3580c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365488#discussion_r1894654965
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
> @@ -6,22 +6,28 @@
>  
>  buildGoModule rec {
>    pname = "protoc-gen-go-grpc";
> -  version = "1.3.0";
> +  version = "1.5.1";

Please separate this in different commits, one for the adoption and another for the bump.
