From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Fri, 11 Apr 2025 07:18:13 +0000
Message-ID: <397791.rc2038948979@nixpkgs.nixlore.dev>
In-Reply-To: <397791.rc2038946540@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev> <397791.rc2038946540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#discussion_r2038948979
X-GitHub-Login: drakon64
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

I feel like it’s easier just to wait for the team to be sorted
