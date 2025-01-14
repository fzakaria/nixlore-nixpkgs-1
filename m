From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.8.0 -> 0.9.1
Date: Tue, 14 Jan 2025 13:49:59 +0000
Message-ID: <372508.rc1914846704@nixpkgs.nixlore.dev>
In-Reply-To: <372508.patch.490e124401eb@nixpkgs.nixlore.dev>
References: <372508@nixpkgs.nixlore.dev> <372508.patch.490e124401eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372508#discussion_r1914846704
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
> @@ -63,71 +67,95 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      description = "Plugin wrapper around Pure Data to allow patching in a wide selection of DAWs";
>      mainProgram = "plugdata";
>      homepage = "https://plugdata.org/";
> -    license = licenses.gpl3;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ PowerUser64 ];
> +    license = lib.licenses.gpl3;

Upstream does not specify GPL3-only vs. GPL3-plus. Seems okay to leave as is for now.
