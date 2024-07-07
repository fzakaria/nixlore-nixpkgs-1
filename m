From: "syvb" <syvb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] imageworsener: modernize and fetch source from GitHub
Date: Sun, 07 Jul 2024 00:28:51 +0000
Message-ID: <325095.rc1667501131@nixpkgs.nixlore.dev>
In-Reply-To: <325095.patch.8e484a4cd100@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev> <325095.patch.8e484a4cd100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095#discussion_r1667501131
X-GitHub-Login: syvb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      ImageWorsener is a cross-platform command-line utility and library for
> +      image scaling and other image processing. It has full support for PNG,
> +      JPEG, BMP formats, experimental support for WebP, read-only support for
> +      GIF, and limited support for some other image formats. It’s not as
> +      fast or memory-efficient as some utilities, but it’s very accurate.
> +    '';
> +    homepage = "https://entropymine.com/imageworsener/";
> +    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/changelog.txt";

I think this results in a changelog URL like `https://entropymine.com/imageworsener/blob/6a43f725425bec281ccca7f5c690379c680e7fa2/changelog.txt`, which 404s?
