From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: move out of vim generated
Date: Fri, 20 Dec 2024 07:26:51 +0000
Message-ID: <366716.rc1893568002@nixpkgs.nixlore.dev>
In-Reply-To: <366716.patch.5333bfa1c3e3@nixpkgs.nixlore.dev>
References: <366716@nixpkgs.nixlore.dev> <366716.patch.5333bfa1c3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366716#discussion_r1893568002
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/codesnap-nvim/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    # needed for the update script
> +    inherit codesnap-lib;
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/mistricky/codesnap.nvim/";
> +    changelog = "https://github.com/mistricky/codesnap.nvim/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/mistricky/codesnap.nvim/releases/tag/${src.tag}";
```
