From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cspell-nvim: init at 2024-11-21
Date: Fri, 10 Jan 2025 00:50:35 +0000
Message-ID: <372514.rc1909628619@nixpkgs.nixlore.dev>
In-Reply-To: <372514.rc1909621336@nixpkgs.nixlore.dev>
References: <372514@nixpkgs.nixlore.dev> <372514.rc1909621336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372514#discussion_r1909628619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -829,6 +829,15 @@ in
>      nvimRequireCheck = "crates";
>    };
>  
> +  cpsell-nvim = super.cspell-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      diagnostics-nvim

Turns out, it's not required.
