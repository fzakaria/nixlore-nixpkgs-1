From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Sat, 28 Jun 2025 14:54:07 +0000
Message-ID: <420244.rc2173313993@nixpkgs.nixlore.dev>
In-Reply-To: <420244.rc2173299301@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev> <420244.rc2173299301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244#discussion_r2173313993
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      with fzf (fuzzy finder) by providing instant previews of files directly in the
> +      fzf preview pane. It supports a wide variety of filetypes—including images and
> +      text—and delivers relevant file information in the terminal. The script aims to
> +      be simple, fast, and highly compatible, making it a useful tool for anyone
> +      leveraging fzf for file navigation or search.
> +    '';
> +    homepage = "https://github.com/niksingh710/fzf-preview";
> +    license = lib.licenses.gpl3;

gpl3Only.
