From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realvnc-vnc-viewer: revert changes caused by captcha
Date: Mon, 24 Jun 2024 11:35:55 +0000
Message-ID: <322152.rc1650882229@nixpkgs.nixlore.dev>
In-Reply-To: <322152.patch.73b8ef0b9591@nixpkgs.nixlore.dev>
References: <322152@nixpkgs.nixlore.dev> <322152.patch.73b8ef0b9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322152#discussion_r1650882229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/linux.nix b/pkgs/tools/admin/realvnc-vnc-viewer/linux.nix
> @@ -13,19 +13,24 @@
> [...]
> +    #   message= ''
> +    #     vnc-viewer can be downloaded from ${url},
> +    #     but the download link require captcha, thus if you wish to use this application,
> +    #     you need to download it manually and use follow command to add downloaded files into nix-store
> +    #
> +    #     $ nix-prefetch-url --type sha256 file:///path/to/${name}
> +    #   '';
> +    # };

```suggestion
```
we have the git history, if we need to restore this
