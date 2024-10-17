From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Thu, 17 Oct 2024 22:52:00 +0000
Message-ID: <349368.rc1805543862@nixpkgs.nixlore.dev>
In-Reply-To: <349368.rc1805496548@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev> <349368.rc1805496548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368#discussion_r1805543862
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -47,14 +50,23 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    gobject-introspection

removed gio
