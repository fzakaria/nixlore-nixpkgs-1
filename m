From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tile-downloader: init at 0.1.0
Date: Sun, 20 Apr 2025 02:16:35 +0000
Message-ID: <400095.rc2051617424@nixpkgs.nixlore.dev>
In-Reply-To: <400095.rc2051614664@nixpkgs.nixlore.dev>
References: <400095@nixpkgs.nixlore.dev> <400095.rc2051614664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400095#discussion_r2051617424
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tile-downloader/package.nix b/pkgs/by-name/ti/tile-downloader/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];
> +

done :3
