From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmy-lua-code-style: init at 1.5.7
Date: Fri, 14 Nov 2025 07:48:55 +0000
Message-ID: <323401.rc2526232829@nixpkgs.nixlore.dev>
In-Reply-To: <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
References: <323401@nixpkgs.nixlore.dev> <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323401#discussion_r2526232829
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cmake,
> +  lib,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (self: {
> +  pname = "emmy-lua-code-style";
> +  version = "1.5.4";

The latest release is 1.5.7.
