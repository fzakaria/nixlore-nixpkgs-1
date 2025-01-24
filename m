From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a-keys-path: init at 0.7.1
Date: Fri, 24 Jan 2025 15:14:43 +0000
Message-ID: <373994.rc1928847221@nixpkgs.nixlore.dev>
In-Reply-To: <373994.rc1928671001@nixpkgs.nixlore.dev>
References: <373994@nixpkgs.nixlore.dev> <373994.rc1928671001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373994#discussion_r1928847221
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    libXrender
> +    libglvnd
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "a-keys-path";
> +      exec = "a-keys-path";

after doing a nixos-rebuild switch, does the desktop environment reload these?

if not, this new change will break the desktop entry
