From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Tue, 29 Oct 2024 03:20:49 +0000
Message-ID: <326778.rc1820028642@nixpkgs.nixlore.dev>
In-Reply-To: <326778.rc1818890364@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.rc1818890364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1820028642
X-GitHub-Login: rc-zb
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

I see. The [manual](https://www.newlisp.org/downloads/manual_frame.html), which I put into account when committing this, only cites GPL v3. However, the [source code](https://www.newlisp.org/downloads/newlisp-10.7.5/newlisp.h) allow any later versions indeed.
