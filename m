From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Tue, 29 Oct 2024 07:49:08 +0000
Message-ID: <326778.rc1820286542@nixpkgs.nixlore.dev>
In-Reply-To: <326778.rc1818890364@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.rc1818890364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1820286542
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      systems applications. Most of the functions you will ever need are
> +      already built in. This includes networking functions, support for
> +      distributed and multicore processing, and Bayesian statistics.
> +    '';
> +    homepage = "https://www.newlisp.org/";
> +    downloadPage = "https://www.newlisp.org/downloads/";
> +    changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";
> +    license = lib.licenses.gpl3Only;

Yeah, it is a bit tricky to find out whether it is `gpl3Only` or `gpl3Plus`.

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206#how-to-determine-license-3
https://www.gnu.org/licenses/identify-licenses-clearly.html
