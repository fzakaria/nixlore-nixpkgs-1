From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: support x86_64-darwin
Date: Tue, 21 Oct 2025 14:38:16 +0000
Message-ID: <394695.rc2448604001@nixpkgs.nixlore.dev>
In-Reply-To: <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
References: <394695@nixpkgs.nixlore.dev> <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394695#discussion_r2448604001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamcmd/package.nix b/pkgs/by-name/st/steamcmd/package.nix
> @@ -24,32 +37,29 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://developer.valvesoftware.com/wiki/SteamCMD";
>      description = "Steam command-line tools";
>      mainProgram = "steamcmd";
> -    platforms = platforms.linux;
> +    platforms = [

aarch64-linux was not supported before, right?
