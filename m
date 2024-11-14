From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Thu, 14 Nov 2024 16:23:03 +0000
Message-ID: <355636.rc1842533274@nixpkgs.nixlore.dev>
In-Reply-To: <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1842533274
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Yet Another macOS SKK Input Method";
> +    homepage = "https://github.com/mtgto/macSKK";
> +    license = licenses.gpl3;

gpl3 is deprecated, either use gpl3Only or gpl3Plus
