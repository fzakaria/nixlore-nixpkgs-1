From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-calculator: init at 0.1.1
Date: Wed, 05 Feb 2025 09:01:11 +0000
Message-ID: <379412.rc1942480448@nixpkgs.nixlore.dev>
In-Reply-To: <379412.rc1942031650@nixpkgs.nixlore.dev>
References: <379412@nixpkgs.nixlore.dev> <379412.rc1942031650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379412#discussion_r1942480448
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/cosmic-utils/calculator/releases/tag/${src.tag or version}";

Done.
