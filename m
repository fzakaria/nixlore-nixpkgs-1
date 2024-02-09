From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Fri, 09 Feb 2024 17:22:48 +0000
Message-ID: <280322.rc1484606157@nixpkgs.nixlore.dev>
In-Reply-To: <280322.rc1473482991@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev> <280322.rc1473482991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#discussion_r1484606157
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/test/default.nix b/pkgs/pkgs-lib/formats/hocon/test/default.nix
> @@ -0,0 +1,5 @@
> +{ pkgs, ... }:
> +{
> +  comprehensive = pkgs.callPackage ./comprehensive { };
> +  backwards-compatibility = pkgs.callPackage ./backwards-compatibility { };

Pushed the broken changes as a fixup commit
