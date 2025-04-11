From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Fri, 11 Apr 2025 15:36:38 +0000
Message-ID: <397791.rc2039796006@nixpkgs.nixlore.dev>
In-Reply-To: <397791.rc2038946540@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev> <397791.rc2038946540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#discussion_r2039796006
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
> @@ -48,24 +49,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  meta = {
>      homepage = "https://github.com/pop-os/cosmic-settings-daemon";
>      description = "Settings Daemon for the COSMIC Desktop Environment";
>      mainProgram = "cosmic-settings-daemon";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [
> -      nyabinary
> -      drakon64

There's no need, it's enough to be in the team-list.nix, but without being in the GitHub team, you can't receive notifications when someone mentions that team. 

Ofborg and GHA, when requesting reviews, tag individual accounts that are part of the "Nixpkgs team-list", it doesn't tag the GitHub team associated with it.
