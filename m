From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: add installation of doc files
Date: Fri, 12 Jul 2024 19:50:59 +0000
Message-ID: <278384.rc1676393109@nixpkgs.nixlore.dev>
In-Reply-To: <278384.rc1672296265@nixpkgs.nixlore.dev>
References: <278384@nixpkgs.nixlore.dev> <278384.rc1672296265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278384#discussion_r1676393109
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
> @@ -23,6 +23,8 @@ stdenvNoCC.mkDerivation rec {
>      # Installing backward compatibility layer
>      install -m0644 zinit{,-side,-install,-autoload}.zsh "$outdir"
>      install -m0755 share/git-process-output.zsh "$outdir"
> +    mkdir -p "$outdir/doc"
> +    install -m0644 doc/zinit.1 "$outdir/doc/zinit.1"

done
