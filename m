From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: init at 2.0.21
Date: Sun, 20 Oct 2024 02:42:37 +0000
Message-ID: <319134.rc1807576553@nixpkgs.nixlore.dev>
In-Reply-To: <319134.patch.6443d95bda51@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev> <319134.patch.6443d95bda51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134#discussion_r1807576553
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -496,7 +496,7 @@ let
>      let
>        extraArgs = removeAttrs args [ "name" "dependencies" "buildInputs" "dontStrip" "dontNpmInstall" "preRebuild" "unpackPhase" "buildPhase" "meta" ];
>      in
> -    stdenv.mkDerivation (finalAttrs: {

@Scrumplex this reverted your https://github.com/NixOS/nixpkgs/commit/4549773edf119c40f3285fd46b662a5ceec2e456
Node2nix generates this file
