From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: 2.2 -> 4.0.2
Date: Sun, 20 Apr 2025 15:13:20 +0000
Message-ID: <400333.rc2051745435@nixpkgs.nixlore.dev>
In-Reply-To: <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev> <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333#discussion_r2051745435
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
> @@ -27,6 +28,18 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  cosmopolitan-cosmocc = fetchzip {
> +    url = "https://github.com/jart/cosmopolitan/releases/download/${finalAttrs.version}/cosmocc-${finalAttrs.version}.zip";

Is that this binary also runs on arm64... (if testing with qemu-user)? Then we can have aarch64 in our platforms
