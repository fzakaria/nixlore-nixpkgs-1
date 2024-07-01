From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Mon, 01 Jul 2024 18:50:17 +0000
Message-ID: <318005.rc1661424884@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1661424884
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  jre,
> +}:
> +let
> +  # we cache potentially unstable upstream inputs (icon and .zip file) via https://web.archive.org - this is a standard procedure in Nixpkgs
> +  icon128 = fetchurl {
> +    url = "https://web.archive.org/web/20240623123147/https://dl.flathub.org/repo/appstream/x86_64/icons/128x128/de.lernsoftware_filius.Filius.png";
> +    sha256 = "sha256-xES6RWf2KiNsukD6GwTuPyiDI6SseADGLb1AkBSTgd8=";
> +  };

in the gitlab repo there's also a 32x32 filius png at /src/deb/filius32.png
