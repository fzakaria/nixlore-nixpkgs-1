From: "Balssh" <Balssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Fri, 18 Oct 2024 16:32:39 +0000
Message-ID: <348105.rc1806759552@nixpkgs.nixlore.dev>
In-Reply-To: <348105.rc1806066245@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.rc1806066245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1806759552
X-GitHub-Login: Balssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "blink-cmp";
> +  inherit version src;
> +  preInstall = ''
> +    mkdir -p target/release
> +    ln -s ${blink-fuzzy-lib}/lib/libblink_cmp_fuzzy.${libExt} target/release/libblink_cmp_fuzzy.${libExt}
> +  '';
> +  meta = {
> +    description = "Performant, batteries-included completion plugin for Neovim";

Added us both as maintainers.
