From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Sun, 24 Nov 2024 22:53:16 +0000
Message-ID: <357718.rc1855566517@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1855405952@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1855405952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1855566517
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +buildGoModule rec {
> +  pname = "cloudquery";
> +  version = "6.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudquery";
> +    repo = "cloudquery";
> +    rev = "cli-v${version}";

Fixed. I think I saw this recommended somewhere before but somehow I didn't use it.
