From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Tue, 09 Jan 2024 18:32:02 +0000
Message-ID: <279472.rc1446460202@nixpkgs.nixlore.dev>
In-Reply-To: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.patch.510bff940270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1446460202
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
> @@ -1,26 +1,43 @@
> [...]
> +    hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
>    };
> +in
> +melpaBuild {
> +  inherit pname ename version src;
> +
> +  packageRequires = [
> +    emacs

```suggestion
```
