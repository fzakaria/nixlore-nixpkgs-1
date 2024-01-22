From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 13:04:01 +0000
Message-ID: <282133.rc1461834394@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460541455@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460541455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461834394
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      sed -i -E 's/\\psfig\{figure=([^,]*)\}/\\includegraphics{\1}/' $f
> +    done
> +
> +    for f in "doc/mtt.tex" "doc/tcad.tex" "doc/ug.tex"; do
> +      sed -i -E 's/^\\documentstyle\[(.*)\]\{(.*)\}/\\documentclass[\1]{\2}\n\\usepackage{graphicx}\n\\usepackage{robinspace}/' $f
> +      sed -i -E 's/\\setlength\{\\footheight\}\{.*\}/%/' $f
> +      sed -i -E 's/\\setstretch\{.*\}/%/' $f
> +    done

OK, I'll do it.
