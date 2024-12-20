From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.moveline-nvim: move to separate folder
Date: Fri, 20 Dec 2024 07:35:18 +0000
Message-ID: <366713.rc1893575842@nixpkgs.nixlore.dev>
In-Reply-To: <366713.patch.d5d221542a39@nixpkgs.nixlore.dev>
References: <366713@nixpkgs.nixlore.dev> <366713.patch.d5d221542a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366713#discussion_r1893575842
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/moveline-nvim/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = {
> +    description = "Neovim plugin for moving lines up and down";
> +    homepage = "https://github.com/willothy/moveline.nvim";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ redxtech ];
> +    badPlatforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"

```suggestion
      lib.systems.inspect.patterns.isDarwin
```
