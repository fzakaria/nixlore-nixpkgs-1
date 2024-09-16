From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: add prompt scripts and share helper
Date: Mon, 16 Sep 2024 12:19:55 +0000
Message-ID: <342032.rc1761041944@nixpkgs.nixlore.dev>
In-Reply-To: <342032.patch.003a8a41e33f@nixpkgs.nixlore.dev>
References: <342032@nixpkgs.nixlore.dev> <342032.patch.003a8a41e33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342032#discussion_r1761041944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstatus/default.nix b/pkgs/applications/version-management/gitstatus/default.nix
> @@ -83,9 +102,26 @@ stdenv.mkDerivation rec {
> [...]
> +      To enable a prompt using gitstatus directly, add one of the following to your NixOS configuration:
> +      `programs.bash.promptInit = "source $(gitstatus-share)/gitstatus.prompt.sh";`
> +      `programs.zsh.promptInit = "source $(gitstatus-share)/gitstatus.prompt.zsh";`
> +
> +      To enable from Home Manager:
> +      `programs.bash.initExtra = "source $(gitstatus-share)/gitstatus.prompt.sh";`
> +      `programs.zsh.initExtra = "source $(gitstatus-share)/gitstatus.prompt.zsh";`
> +

```suggestion
```
We won't notice in nixpkgs when this changes in home-manager.
