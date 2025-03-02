From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Sun, 02 Mar 2025 09:08:50 +0000
Message-ID: <385857.rc1976577151@nixpkgs.nixlore.dev>
In-Reply-To: <385857.patch.ab0e48d8fa1b@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev> <385857.patch.ab0e48d8fa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#discussion_r1976577151
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -119,7 +119,13 @@ stdenv.mkDerivation {
> [...]
>      description = "Mozilla Firefox, free web browser (binary package)";
>      homepage = "https://www.mozilla.org/firefox/";
> -    license = licenses.mpl20;
> +    license = {
> +      shortName = "firefox";
> +      fullName = "Firefox Terms of Use";
> +      url = "https://www.mozilla.org/about/legal/terms/firefox/";
> +      free = false;

Maybe we should have a comment explaining why?
