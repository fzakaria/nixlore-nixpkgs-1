From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbenv: 1.2.0 -> 1.3.0 and migrate to pkgs/by-name and format using nixfmt
Date: Tue, 05 Nov 2024 23:00:40 +0000
Message-ID: <353850.rc1830157995@nixpkgs.nixlore.dev>
In-Reply-To: <353850.patch.3a44a90e924b@nixpkgs.nixlore.dev>
References: <353850@nixpkgs.nixlore.dev> <353850.patch.3a44a90e924b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353850#discussion_r1830157995
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
> @@ -24,19 +29,20 @@ stdenv.mkDerivation rec {
>      mv libexec $out
>      ln -s $out/libexec/rbenv $out/bin/rbenv
>  
> -    installShellCompletion completions/rbenv.{bash,zsh}
> +    installShellCompletion --zsh completions/_rbenv
> +    installShellCompletion --bash completions/rbenv.bash

what's this change?
