From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Wed, 26 Jun 2024 10:23:12 +0000
Message-ID: <318005.rc1654545824@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1654545824
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  pname = "filius";
> +
> +  # UPDATE instructions
> +  #
> +  # - Open https://www.lernsoftware-filius.de/Herunterladen and copy download link to clipboard.
> +  #   (e.g. https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.1.zip)
> +  # - identify the new version string.
> +  version = "2.5.1";

this is actually not the latest version, [their source code repo](https://gitlab.com/filius1/filius) is at 2.6.0
