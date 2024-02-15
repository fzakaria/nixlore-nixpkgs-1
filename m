From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Thu, 15 Feb 2024 16:42:21 +0000
Message-ID: <288895.rc1491312324@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1491312324
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook postinstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Rainbow table generator to be used for cracking password";
> +    homepage = "https://gitlab.com/kalilinux/packages/rainbowcrack";
> +    maintainers = with maintainers; [ tochiaha ];
> +    mainProgram = "rainbowcrack";

There is no `$out/bin/rainbowcrack`, maybe you meant `rcrack`?
