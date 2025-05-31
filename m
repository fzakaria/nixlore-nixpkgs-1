From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kagen: init at 1.1.0
Date: Sat, 31 May 2025 06:18:18 +0000
Message-ID: <411249.rc2117379334@nixpkgs.nixlore.dev>
In-Reply-To: <411249.rc2117066577@nixpkgs.nixlore.dev>
References: <411249@nixpkgs.nixlore.dev> <411249.rc2117066577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411249#discussion_r2117379334
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    hash = "sha256-FSlTNOQgwPGOn4mIVIgFejvU0dpyydomHYJOKPz1UjU=";
> +  };
> +
> +  patches = [
> +    # replace asm by builtin function to ensure compatibility with arm64
> +    (fetchpatch2 {
> +      url = "https://github.com/KarlsruheGraphGeneration/KaGen/commit/cab9d5dc6cc256972e52675ad9c385524d40ecd9.patch?index=full";
> +      hash = "sha256-iwmHoZy5CNFiOF9P2IPMIkw5cK4ywOtI3K28g8rGK/w=";

thanks, there is a typol mistake in the query parameter, the `index=full` should be `full_index=1`.
