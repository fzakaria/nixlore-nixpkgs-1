From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: point manual contributing guides to devmode's README
Date: Tue, 27 May 2025 16:20:30 +0000
Message-ID: <411326.rc2109642763@nixpkgs.nixlore.dev>
In-Reply-To: <411326.patch.cbc0999e3dca@nixpkgs.nixlore.dev>
References: <411326@nixpkgs.nixlore.dev> <411326.patch.cbc0999e3dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411326#discussion_r2109642763
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -37,7 +37,9 @@ Make sure that your local files aren't added to Git history by adding the follow
>  /**/.direnv
>  ```
>  
> -You might want to also use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#devmode) while editing the manual.
> +### `devmode` {#sec-contributing-devmode}
> +
> +Use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) to hot reload updates to the manual.

```suggestion
Use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) for a live preview when editing the manual.
```
