From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Wed, 26 Jun 2024 10:30:36 +0000
Message-ID: <318005.rc1654554434@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1654554434
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      are designed to support discovery-based learning in particular.";
> +    '';
> +    license = with lib.licenses; [
> +      gpl2
> +      gpl3
> +    ];
> +    maintainers = with lib.maintainers; [ rcmlz ];
> +    platforms = lib.platforms.all;

i guess it doesn't run all all platforms (?) but the icons only work on systems supporting freedesktop
