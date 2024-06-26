From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Wed, 26 Jun 2024 12:10:29 +0000
Message-ID: <318005.rc1654690206@nixpkgs.nixlore.dev>
In-Reply-To: <318005.rc1654543818@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev> <318005.rc1654543818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1654690206
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  # - identify the new version string.
> +  version = "2.5.1";
> +
> +  # - Open http://web.archive.org and paste download link from clipboard into "Save Page Now" field and hit the "Save Page" button.
> +  # - Unselect "Save Error Pages" and hit "Save Page" again.
> +  # - Wait for the archive link to be generated and copy it to the url field - adjust hash accordingly.
> +  src = fetchzip {
> +    url = "https://web.archive.org/web/20240623122638/https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.1.zip";

Apparently sometimes only the latest .zip is kept. E.g. https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.0.zip is not there anymore. On [PR](https://github.com/NixOS/nixpkgs/pull/316431) for TigerJython I was told that using web.archive.org is very common in Nix in such cases.
