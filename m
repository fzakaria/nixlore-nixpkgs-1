From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.one-small-step-for-vimkind: init at 2024-11-07
Date: Fri, 08 Nov 2024 00:06:36 +0000
Message-ID: <354337.rc1833523570@nixpkgs.nixlore.dev>
In-Reply-To: <354337.patch.0b163fa12a3f@nixpkgs.nixlore.dev>
References: <354337@nixpkgs.nixlore.dev> <354337.patch.0b163fa12a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354337#discussion_r1833523570
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -9930,6 +9930,18 @@ final: prev:
>      meta.homepage = "https://github.com/Almo7aya/openingh.nvim/";
>    };
>  
> +  one-small-step-for-vimkind = buildVimPlugin {
> +    pname = "one-small-step-for-vimkind";
> +    version = "2024-11-07";

```suggestion
    version = "2024-10-15";
```
https://github.com/jbyuki/one-small-step-for-vimkind/commit/ad065ad2c814249cfb9e344ce5b2b35d36fbc09f
