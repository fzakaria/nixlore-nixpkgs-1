From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yt-dlp-dearrow: init at 2023.01.01
Date: Sat, 27 Jul 2024 01:33:19 +0000
Message-ID: <330058.rc1693720329@nixpkgs.nixlore.dev>
In-Reply-To: <330058.patch.0a23f138457e@nixpkgs.nixlore.dev>
References: <330058@nixpkgs.nixlore.dev> <330058.patch.0a23f138457e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330058#discussion_r1693720329
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yt-dlp-dearrow/default.nix b/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +
> +buildPythonPackage {
> +  pname = "yt-dlp-dearrow";
> +  version = "2023.01.01"; # setup.cfg

```suggestion
  version = "2023.01.01-unstable-2024-01-13"; # setup.cfg
```
