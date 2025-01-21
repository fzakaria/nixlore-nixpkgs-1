From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Tue, 21 Jan 2025 10:28:51 +0000
Message-ID: <375307.rc1923467684@nixpkgs.nixlore.dev>
In-Reply-To: <375307.rc1922784542@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.rc1922784542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1923467684
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,40 @@
> [...]
>  
> -    install -Dm644 otf/*.otf                                 -t $out/share/fonts/opentype
> -    install -Dm644 Changes README.markdown README.xelualatex -t $out/share/doc/${pname}-${version}
> +    install -Dm644 build/*.ttf  -t $out/share/fonts/truetype
> +    install -Dm644 build/*.otf  -t $out/share/fonts/opentype
> +    install -Dm644 web/*.woff   -t $out/share/fonts/woff
> +
> +    install -Dm644 Changes README.md README.xelualatex -t $out/share/doc/${pname}-${version}

> Or was your comment only in regards to `install -Dm644 Changes README.md README.xelualatex -t $out/share/doc/${pname}-${version}`, not the OTF and WOFF fonts?

yes, only that line, not the rest :)
