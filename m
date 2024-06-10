From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Mon, 10 Jun 2024 15:20:03 +0000
Message-ID: <317006.rc1633434551@nixpkgs.nixlore.dev>
In-Reply-To: <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev> <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#discussion_r1633434551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glrnvim/package.nix b/pkgs/by-name/gl/glrnvim/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -Dm644 glrnvim.svg $out/share/icons/hicolor/scalable/apps/glrnvim.svg
> +  '';
> +
> +  meta = {
> +    description = "A really fast & stable neovim GUI could be accelerated by GPU";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ aacebedo ];
> +    platforms = lib.platforms.unix;

unix is the default platform for buildRustPackage. So we can commit that.
