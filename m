From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humblebundle-downloader: init at 0.4.3
Date: Sun, 16 Feb 2025 22:04:54 +0000
Message-ID: <382653.rc1957425176@nixpkgs.nixlore.dev>
In-Reply-To: <382653.patch.a5b2caac92f3@nixpkgs.nixlore.dev>
References: <382653@nixpkgs.nixlore.dev> <382653.patch.a5b2caac92f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382653#discussion_r1957425176
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humblebundle-downloader/package.nix b/pkgs/by-name/hu/humblebundle-downloader/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    parsel
> +    requests
> +  ];
> +
> +  meta = {
> +    description = "Download your Humble Bundle Library";
> +    mainProgram = "hbd";
> +    homepage = "https://github.com/xtream1101/humblebundle-downloader";

```suggestion
    homepage = "https://github.com/xtream1101/humblebundle-downloader";
    changelog = "https://github.com/xtream1101/humblebundle-downloader/releases/tag/${version}"
```
