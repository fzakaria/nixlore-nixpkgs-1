From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimRequireCheckHook: Fix dependency list
Date: Mon, 16 Sep 2024 09:44:25 +0000
Message-ID: <342240.rc1760836054@nixpkgs.nixlore.dev>
In-Reply-To: <342240.rc1760823200@nixpkgs.nixlore.dev>
References: <342240@nixpkgs.nixlore.dev> <342240.rc1760823200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342240#discussion_r1760836054
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -10,7 +10,7 @@ neovimRequireCheckHook () {
>  		# editorconfig-checker-disable
>          export HOME="$TMPDIR"
>          @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
> -            --cmd "set rtp+=$out,${dependencies/ /,}" \

no, this is just bash
see the commit message: https://github.com/NixOS/nixpkgs/pull/342240/commits/b8581496dfb668d839e879c8e17393d44b726887
