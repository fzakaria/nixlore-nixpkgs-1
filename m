From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tile-downloader: init at 0.1.0
Date: Sun, 20 Apr 2025 10:50:24 +0000
Message-ID: <400095.rc2051694149@nixpkgs.nixlore.dev>
In-Reply-To: <400095.rc2051585372@nixpkgs.nixlore.dev>
References: <400095@nixpkgs.nixlore.dev> <400095.rc2051585372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400095#discussion_r2051694149
X-GitHub-Login: scd31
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

oki I did it again :3
