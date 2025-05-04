From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.1 -> 1.4.2
Date: Sun, 04 May 2025 19:14:18 +0000
Message-ID: <403821.rc2072687999@nixpkgs.nixlore.dev>
In-Reply-To: <403821.patch.9d4ca9fda9a4@nixpkgs.nixlore.dev>
References: <403821@nixpkgs.nixlore.dev> <403821.patch.9d4ca9fda9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403821#discussion_r2072687999
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -38,6 +39,13 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/aristocratos/btop/commit/c3b225f536a263eb6d35708b1057dd4a6f1524a5.patch";

can you add a name for what it's for and maybe a note
