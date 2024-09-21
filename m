From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zstd: init at 0-unstable-2020-06-03
Date: Sat, 21 Sep 2024 12:47:31 +0000
Message-ID: <343489.rc1769550983@nixpkgs.nixlore.dev>
In-Reply-To: <343489@nixpkgs.nixlore.dev>
References: <343489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343489#discussion_r1769550983
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preInstall = ''
> +    outd=$out/share/emacs/site-lisp/elpa/zstd-20200603.0
> +    install -Dm755 -t $outd zstd-core${libExt}
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/syohex/emacs-zstd";
> +    description = "libzstd binding of Emacs Lisp";

```suggestion
    description = "Zstd bindings for Emacs Lisp";
```
