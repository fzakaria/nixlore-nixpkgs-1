From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add prompt scripts and share helper
Date: Tue, 17 Sep 2024 17:50:55 +0000
Message-ID: <342032.rc1763651097@nixpkgs.nixlore.dev>
In-Reply-To: <342032.rc1761043861@nixpkgs.nixlore.dev>
References: <342032@nixpkgs.nixlore.dev> <342032.rc1761043861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342032#discussion_r1763651097
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstatus/default.nix b/pkgs/applications/version-management/gitstatus/default.nix
> @@ -83,9 +102,26 @@ stdenv.mkDerivation rec {
> [...]
> +      `programs.zsh.promptInit = "source $(gitstatus-share)/gitstatus.prompt.zsh";`
> +
> +      To enable from Home Manager:
> +      `programs.bash.initExtra = "source $(gitstatus-share)/gitstatus.prompt.sh";`
> +      `programs.zsh.initExtra = "source $(gitstatus-share)/gitstatus.prompt.zsh";`
> +
> +      Afterwards you can customize your prompt using the `$PS1` environment variable for Bash or the `$PROMPT` and
> +      `$RPROMPT` variables for Zsh, simply include `$GITSTATUS_PROMPT` where desired. For control over the format of

Replaced with a recommendation to see the project homepage for details on customization
