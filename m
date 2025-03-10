From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-absorb: 0.6.17 -> 0.7.0
Date: Mon, 10 Mar 2025 18:02:08 +0000
Message-ID: <388650.rc1987781037@nixpkgs.nixlore.dev>
In-Reply-To: <388650.patch.8f63a8384dee@nixpkgs.nixlore.dev>
References: <388650@nixpkgs.nixlore.dev> <388650.patch.8f63a8384dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388650#discussion_r1987781037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-absorb/default.nix b/pkgs/applications/version-management/git-absorb/default.nix
> @@ -8,19 +8,24 @@
> [...]
> +
> +  checkFlags = [
> +    "--skip=tests::and_rebase_flag_with_rebase_options"
> +    "--skip=tests::and_rebase_flag"
> +  ];
>  
>    postInstall =
>      ''

man page fails to install because we need to run a build command.
