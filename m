From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:10:15 +0000
Message-ID: <299409.rc1557927461@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.b871844aa09c@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.b871844aa09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557927461
X-GitHub-Login: infinisil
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

Needs documentation
