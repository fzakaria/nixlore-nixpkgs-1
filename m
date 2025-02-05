From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volatility2-bin: init at 2.6.1
Date: Wed, 05 Feb 2025 01:36:59 +0000
Message-ID: <379461.rc1942131493@nixpkgs.nixlore.dev>
In-Reply-To: <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
References: <379461@nixpkgs.nixlore.dev> <379461.patch.4bb0cf44b826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379461#discussion_r1942131493
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volatility2-bin/package.nix b/pkgs/by-name/vo/volatility2-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mainProgram = "volatility2";
> +    description = "An advanced memory forensics framework";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];
> +    maintainers = with lib.maintainers; [ ivyfanchiang ];
> +    license = lib.licenses.gpl2;

Add `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];` and `changelog = "https://github.com/volatilityfoundation/volatility/releases/tag/${finalAttrs.version}";`
