From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tscli: init at 0.0.7
Date: Tue, 03 Jun 2025 20:09:58 +0000
Message-ID: <413709.rc2124839597@nixpkgs.nixlore.dev>
In-Reply-To: <413709.rc2124837908@nixpkgs.nixlore.dev>
References: <413709@nixpkgs.nixlore.dev> <413709.rc2124837908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413709#discussion_r2124839597
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tscli/package.nix b/pkgs/by-name/ts/tscli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +}:
> +
> +buildGoModule rec {

hot, I forgot about that
