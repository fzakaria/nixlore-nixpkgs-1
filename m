From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Mon, 10 Jun 2024 15:19:34 +0000
Message-ID: <317006.rc1633433895@nixpkgs.nixlore.dev>
In-Reply-To: <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev> <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#discussion_r1633433895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glrnvim/package.nix b/pkgs/by-name/gl/glrnvim/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 glrnvim.desktop -t $out/share/applications
> +    install -Dm644 glrnvim.svg $out/share/icons/hicolor/scalable/apps/glrnvim.svg
> +  '';
> +
> +  meta = {
> +    description = "A really fast & stable neovim GUI could be accelerated by GPU";

There was recently a tree wide change which fixed many meta.descriptions to not contain a leading The or A. Please drop that to keep the codebase in a clean state.
