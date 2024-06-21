From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:29:52 +0000
Message-ID: <311795.rc1648536594@nixpkgs.nixlore.dev>
In-Reply-To: <311795.rc1648502229@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.rc1648502229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648536594
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> +{ system }:

It's supposed to be nix-build with the full path to that exact nix file. I didn't realize the other bootstrap tools were accessible from the nixpkgs default entry point. I'll set up an entry for them soon.
