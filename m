From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 17:20:25 +0000
Message-ID: <386514.rc2071922538@nixpkgs.nixlore.dev>
In-Reply-To: <386514.patch.2b241859a155@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.patch.2b241859a155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071922538
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
> @@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      bash
> +    catch2_3

Is this actually a checkInputs?
