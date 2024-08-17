From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pym3u8downloader: init at 0.1.5
Date: Sat, 17 Aug 2024 21:07:43 +0000
Message-ID: <335463.rc1720834265@nixpkgs.nixlore.dev>
In-Reply-To: <335463.patch.835fa4c61020@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev> <335463.patch.835fa4c61020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463#discussion_r1720834265
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pym3u8downloader/default.nix b/pkgs/development/python-modules/pym3u8downloader/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    repo = "pym3u8downloader";
> +    rev = version;
> +    hash = "sha256-Kcvtl4jP2pSiETTKUmuiBsysxaFfd4K/E2/nXY8Vlw8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
