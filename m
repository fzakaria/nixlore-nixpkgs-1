From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graplang: init at 1.46
Date: Fri, 08 Dec 2023 12:33:25 +0000
Message-ID: <272864.rc1420376305@nixpkgs.nixlore.dev>
In-Reply-To: <272864.rc1420368196@nixpkgs.nixlore.dev>
References: <272864@nixpkgs.nixlore.dev> <272864.rc1420368196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272864#discussion_r1420376305
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graplang/package.nix b/pkgs/by-name/gr/graplang/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    longDescription = ''
> +      Grap is an Expressive language for describing graphs and incorporating
> +      them in typeset documents.  It is implemented as a preprocessor to
> +      Kernigan's pic language for describing languages, so any system that can
> +      use pic can use grap. For sure, TeX and groff can use it.
> +    '';
> +    homepage = "https://www.lunabase.org/~faber/Vault/software/grap/";
> +    changelog = "https://github.com/snorerot13/grap/blob/master/CHANGES";

The GitHub repo has neither [releases](https://github.com/snorerot13/grap/releases) nor [tags](https://github.com/snorerot13/grap/tags) opposed to the [homepage](https://www.lunabase.org/~faber/Vault/software/grap/) which provides a link to the versioned sources.
