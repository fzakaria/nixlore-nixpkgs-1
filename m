From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Thu, 25 Jul 2024 16:07:57 +0000
Message-ID: <315453.rc1691744236@nixpkgs.nixlore.dev>
In-Reply-To: <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1691744236
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +            bash
> +            findutils
> +            gawk
> +            imagemagick
> +            procps
> +          ]
> +          ++ lib.optionals waylandSupport [
> +            sway

```suggestion
```
azote should work on other wayland windows, not just sway
