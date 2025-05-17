From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: rev2 enhancements to path handling, manpages, shell-completion
Date: Sat, 17 May 2025 03:19:10 +0000
Message-ID: <402678.rc2093864970@nixpkgs.nixlore.dev>
In-Reply-To: <402678.patch.3dc449dadbc5@nixpkgs.nixlore.dev>
References: <402678@nixpkgs.nixlore.dev> <402678.patch.3dc449dadbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402678#discussion_r2093864970
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -2,12 +2,21 @@
> [...]
> +  installShellFiles,
>    python3,
>    strace,
>    systemd,
>    iproute2,
> +  stdenv,
> +  enableDocumentationFeature ? true,
> +  enableDocumentationGeneration ? true,

What are these two different in?
