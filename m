From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.withPackages: replace postBuild with install-tl like script
Date: Sat, 23 Mar 2024 19:55:37 +0000
Message-ID: <294826.rc1536684389@nixpkgs.nixlore.dev>
In-Reply-To: <294826.rc1536681631@nixpkgs.nixlore.dev>
References: <294826@nixpkgs.nixlore.dev> <294826.rc1536681631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294826#discussion_r1536684389
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh b/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh
> @@ -0,0 +1,327 @@
> [...]
> +TEXMFROOT="$texmfroot"
> +TEXMFDIST="$texmfdist"
> +export PATH="$out/bin:$PATH"
> +TEXMFSYSCONFIG="$out/share/texmf-config"
> +TEXMFSYSVAR="$out/share/texmf-var"
> +export TEXMFCNF="$TEXMFSYSCONFIG/web2c"
> +
> +do_postinst_stuff

(To clarify: `do_postinst_stuff` is literally the name of the corresponding function in `install-tl`, I didn't make it up.)
