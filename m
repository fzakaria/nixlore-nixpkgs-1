From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Fri, 18 Oct 2024 19:01:04 +0000
Message-ID: <347836.rc1806914339@nixpkgs.nixlore.dev>
In-Reply-To: <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev> <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#discussion_r1806914339
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -0,0 +1,289 @@
> [...]
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [
> +      zanculmarktum
> +      kuwii
> +      rhysmdnz
> +    ];
> +  };

Please set `meta.mainProgram`, order `meta` attrs alphabetically and remove `with lib;`
