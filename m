From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fcitx5-rose-pine
Date: Fri, 01 Mar 2024 02:33:04 +0000
Message-ID: <292478.rc1508413072@nixpkgs.nixlore.dev>
In-Reply-To: <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev> <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478#discussion_r1508413072
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fcitx5 themes based on Rosé Pine";
> +    homepage = "https://github.com/rose-pine/fcitx5";
> +    maintainers = with maintainers; [ RoseHobgoblin ];

You are a first time contributor, you must add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix via a separate commit.

See https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers and https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
