From: "jennifgcrl" <jennifgcrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dm-mono: init at 0.0
Date: Tue, 13 May 2025 13:36:00 +0000
Message-ID: <406635.rc2086851182@nixpkgs.nixlore.dev>
In-Reply-To: <406635.rc2086790894@nixpkgs.nixlore.dev>
References: <406635@nixpkgs.nixlore.dev> <406635.rc2086790894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406635#discussion_r2086851182
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "dm-mono";
> +  version = "0.0";

i add changelog but left it as a URL - i think upstream is unlikely to be serious about release management
