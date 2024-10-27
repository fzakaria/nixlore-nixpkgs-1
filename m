From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 27 Oct 2024 16:17:32 +0000
Message-ID: <344922.rc1818133916@nixpkgs.nixlore.dev>
In-Reply-To: <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1818133916
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    owner = "gkv311";
> +    repo = "sview";
> +    rev = version;
> +    hash = "sha256-mbEacdBQchziXoZ5vJUiEpa/iHeXeaozte2aXs50/Fo=";
> +  };
> +
> +  droidSansFallback = fetchurl {
> +    url = "https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/main/data/fonts/DroidSansFallbackFull.ttf";

Should not fetch straight from main in case the file is moved or deleted
