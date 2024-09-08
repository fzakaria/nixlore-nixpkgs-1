From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Sun, 08 Sep 2024 22:38:08 +0000
Message-ID: <334924.rc1749381312@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1749381312
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -110,7 +110,7 @@ let
>        inherit lib;
>        inherit (self) config;
>        inherit (self) runtimeShell stdenv stdenvNoCC;
> -      inherit (self.pkgsBuildHost) jq shellcheck-minimal;
> +      inherit (self.pkgsBuildHost) jq shellcheck-minimal unixtools tmate;

Why was this change needed?
