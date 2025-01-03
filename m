From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Fri, 03 Jan 2025 17:11:12 +0000
Message-ID: <367106.rc1901992885@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1901986187@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1901986187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1901992885
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -338,6 +338,8 @@
>  
>  - `programs.fzf.keybindings` now supports the fish shell.
>  
> +- The `jupyter` service is now compatible with `Jupyter Notebook 7`. See [https://jupyter-notebook.readthedocs.io/en/latest/migrate_to_notebook7.html](https://jupyter-notebook.readthedocs.io/en/latest/migrate_to_notebook7.html) for details.

Added to 24.11 release notes.
