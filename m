From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tailwind-tools-nvim: init at 2024-09-15
Date: Mon, 16 Sep 2024 18:19:41 +0000
Message-ID: <342363.rc1761641472@nixpkgs.nixlore.dev>
In-Reply-To: <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
References: <342363@nixpkgs.nixlore.dev> <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342363#discussion_r1761641472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17975,5 +17978,15 @@ final: prev:
> [...]
> +      owner = "luckasRanarison";
> +      repo = "tailwind-tools.nvim";
> +      rev = "41e901e7b4470082b5388b8385249632642c2510";
> +      hash = "sha256-eDog1SXn1qS9ZjeG5709BU2qxzOUqa6V+gbBkW1xbqw=";
> +    };
> +    meta.homepage = "https://github.com/luckasRanarison/tailwind-tools.nvim";
> +  };
>  }

```suggestion
  };


}
```
