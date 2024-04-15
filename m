From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapCC, wrapBintools, stdenv: make Nix code a bit more consistent
Date: Mon, 15 Apr 2024 20:45:09 +0000
Message-ID: <304033.rc1566417781@nixpkgs.nixlore.dev>
In-Reply-To: <304033.patch.0198f43efbe1@nixpkgs.nixlore.dev>
References: <304033@nixpkgs.nixlore.dev> <304033.patch.0198f43efbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304033#discussion_r1566417781
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -328,12 +328,12 @@ in
>      assert isBuiltByBootstrapFilesCompiler prevStage.patchelf;
>      stageFun prevStage {
>        name = "bootstrap-stage-xgcc";
> -      overrides = final: prev: {

I thought some people were trying to move away from `self` `super`?
