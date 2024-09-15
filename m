From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 21:20:18 +0000
Message-ID: <339921.rc1760337921@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1760336175@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1760336175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760337921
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

see commit message: https://github.com/NixOS/nixpkgs/pull/339921/commits/03266aa56ad8bcc9d35c6f9d049af6d2e9d9db4a
