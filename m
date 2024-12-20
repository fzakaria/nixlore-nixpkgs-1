From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sniprun: move to separate folder
Date: Fri, 20 Dec 2024 07:33:29 +0000
Message-ID: <366711.rc1893574225@nixpkgs.nixlore.dev>
In-Reply-To: <366711.patch.3aba35bfd923@nixpkgs.nixlore.dev>
References: <366711@nixpkgs.nixlore.dev> <366711.patch.3aba35bfd923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366711#discussion_r1893574225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/sniprun/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    # needed for the update script
> +    inherit sniprun-bin;
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/michaelb/sniprun/";
> +    changelog = "https://github.com/michaelb/sniprun/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/michaelb/sniprun/blob/${src.tag}/CHANGELOG.md";
```
