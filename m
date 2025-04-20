From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tile-downloader: init at 0.1.0
Date: Sun, 20 Apr 2025 02:27:23 +0000
Message-ID: <400095.rc2051618836@nixpkgs.nixlore.dev>
In-Reply-To: <400095.rc2051585372@nixpkgs.nixlore.dev>
References: <400095@nixpkgs.nixlore.dev> <400095.rc2051585372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400095#discussion_r2051618836
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tile-downloader/package.nix b/pkgs/by-name/ti/tile-downloader/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "tile-downloader";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.scd31.com";
> +    owner = "stephen";
> +    repo = "tile-downloader";
> +    tag = "v${version}";

~any reason you didn't do this @scd31?~ seems like you accidentally reverted applying these suggestions
