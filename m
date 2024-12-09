From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ankama-launcher
Date: Mon, 09 Dec 2024 10:01:41 +0000
Message-ID: <363509.rc1875697951@nixpkgs.nixlore.dev>
In-Reply-To: <363509.patch.15e6dc7b50ae@nixpkgs.nixlore.dev>
References: <363509@nixpkgs.nixlore.dev> <363509.patch.15e6dc7b50ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363509#discussion_r1875697951
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -12,8 +12,8 @@ let
>    # As it does not encode the version, we use the wayback machine (web.archive.org) to get a fixed URL.
>    # To update the client, head to web.archive.org and create a new snapshot of the download page.
>    src = fetchurl {
> -    url = "https://web.archive.org/web/20241202103051/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
> -    hash = "sha256-jI/qcIIrNU9ViaZ/LKMkUETXZpintDsofSgiRfe4GOU=";
> +    url = "https://web.archive.org/web/20241209091715/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
> +    hash = "sha256-ii156AkxkqNCFmcMwfYn8AMX3/vJWUDKRbF6Cs0QIYw=";

Does this change come with an actual version bump of the launcher? If not that's fine, just checking :p
