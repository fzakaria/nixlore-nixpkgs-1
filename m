From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make node-based built-in LSPs work on NixOS
Date: Sat, 09 Nov 2024 20:23:35 +0000
Message-ID: <354063.rc1835516079@nixpkgs.nixlore.dev>
In-Reply-To: <354063.rc1835327394@nixpkgs.nixlore.dev>
References: <354063@nixpkgs.nixlore.dev> <354063.rc1835327394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354063#discussion_r1835516079
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -148,6 +150,7 @@ rustPlatform.buildRustPackage rec {
>      protobuf
>      rustPlatform.bindgenHook
>      cargo-about
> +    makeWrapper

Done. Adding nodejs to the build inputs directly is not necessary, right?
