From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:49:07 +0000
Message-ID: <286522.rc1478647480@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.86a94a43bfce@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.86a94a43bfce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478647480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -108,3 +108,7 @@ charset = unset
>  [lib/tests/*.plist]
>  indent_style = tab
>  insert_final_newline = unset
> +
> +[pkgs/kde/generated/**]
> +insert_final_newline = unset
> +end_of_line = unset

We should really set those otherwise the diff will probably sometimes be broken.
