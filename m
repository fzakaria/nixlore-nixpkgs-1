From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: support x86_64-darwin
Date: Wed, 22 Oct 2025 00:27:22 +0000
Message-ID: <394695.rc2450037580@nixpkgs.nixlore.dev>
In-Reply-To: <394695.rc2448604001@nixpkgs.nixlore.dev>
References: <394695@nixpkgs.nixlore.dev> <394695.rc2448604001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394695#discussion_r2450037580
X-GitHub-Login: Feyorsh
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

Correct
