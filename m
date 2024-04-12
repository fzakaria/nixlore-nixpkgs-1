From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 00:03:07 +0000
Message-ID: <299409.rc1561868615@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557927461@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557927461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561868615
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,15 @@
> +{ lib }:
> +let
> +  internal = import ./internal.nix { inherit lib; };
> +in
> +{
> +  ipv4 = {
> +    fromCidrString =

Done!
