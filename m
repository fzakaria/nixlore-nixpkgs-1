From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kagen: init at 1.1.0
Date: Sat, 31 May 2025 02:28:22 +0000
Message-ID: <411249.rc2117066577@nixpkgs.nixlore.dev>
In-Reply-To: <411249.patch.2d5f476a03e7@nixpkgs.nixlore.dev>
References: <411249@nixpkgs.nixlore.dev> <411249.patch.2d5f476a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411249#discussion_r2117066577
X-GitHub-Login: ethancedwards8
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

i get `sha256-WZ/4GL8BUlchTIydPGOUzuQaK8DOdmjyY3UPZPL/Zno=` here
