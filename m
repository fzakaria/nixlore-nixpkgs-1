From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost-desktop: 5.9.0 -> 5.10.2; build from source
Date: Sun, 12 Jan 2025 10:31:24 +0000
Message-ID: <370210.rc1912418039@nixpkgs.nixlore.dev>
In-Reply-To: <370210.rc1912169676@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev> <370210.rc1912169676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210#discussion_r1912418039
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
> @@ -1,76 +1,93 @@
> [...]
> -  version = "5.9.0";
> -
> -  srcs = {
> -    "x86_64-linux" = {
> -      url = "https://releases.mattermost.com/desktop/${version}/${pname}-${version}-linux-x64.tar.gz";
> -      hash = "sha256-zLKdfu5p7TyJOw8vJX7i/uu4j0PrUf2/BDmb1kdqqMc=";
> -    };
> +  version = "5.10.2";

Added a separate commit with the update.
