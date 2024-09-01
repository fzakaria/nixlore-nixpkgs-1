From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sun, 01 Sep 2024 14:46:19 +0000
Message-ID: <326102.rc1740128247@nixpkgs.nixlore.dev>
In-Reply-To: <326102.rc1735378768@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.rc1735378768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1740128247
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  copyDesktopItems,
> +  jre,
> +}:
> +let
> +  # we cache potentially unstable upstream inputs (icon and .zip file) via https://web.archive.org - this is a standard procedure in Nixpkgs
> +  icon128 = fetchurl {
> +    url = "https://web.archive.org/web/20240623123147/https://dl.flathub.org/repo/appstream/x86_64/icons/128x128/de.lernsoftware_filius.Filius.png";
> +    sha256 = "sha256-xES6RWf2KiNsukD6GwTuPyiDI6SseADGLb1AkBSTgd8=";

i already asked about this: <https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1654543818>
