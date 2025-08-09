From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uart: init at 0.1.1
Date: Sat, 09 Aug 2025 09:43:29 +0000
Message-ID: <394579.rc2264635267@nixpkgs.nixlore.dev>
In-Reply-To: <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
References: <394579@nixpkgs.nixlore.dev> <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394579#discussion_r2264635267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uart/package.nix b/pkgs/by-name/mt/mtk_uart/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "981213";
> +    repo = "mtk_uartboot";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mwwm2TVBfOEqvQIP0Vl4Q2SkcZxX1JP7rShmjaY+pWE=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
