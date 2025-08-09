From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uart: init at 0.1.1
Date: Sat, 09 Aug 2025 09:43:40 +0000
Message-ID: <394579.rc2264635425@nixpkgs.nixlore.dev>
In-Reply-To: <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
References: <394579@nixpkgs.nixlore.dev> <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394579#discussion_r2264635425
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uart/package.nix b/pkgs/by-name/mt/mtk_uart/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libusb1
> +  ];
> +
> +  meta = {
> +    description = "A tool for MediaTek UART boot mode";

```suggestion
    description = "Tool for MediaTek UART boot mode";
```
Not start with the definite or an indefinite article.
