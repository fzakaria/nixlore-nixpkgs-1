From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Tue, 11 Feb 2025 19:57:50 +0000
Message-ID: <381219.rc1951512720@nixpkgs.nixlore.dev>
In-Reply-To: <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1951512720
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
> -    # Official checksum is published at https://github.com/xiph/flac/releases/tag/${version}
> -    hash = "sha256-bFjmnNIjSPRBuGEJK4JeWR0Lgi4QbebrDuTQXScgW3A=";
> +  src = fetchFromGitHub {
> +    owner = "xiph";
> +    repo = "flac";
> +    tag = finalAttrs.version;
> +    hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
>    };

The release on GitHub is very recent, I expect https://xiph.org/flac/download.html will be updated as well with the new release later, so we can continue to take it from there.
