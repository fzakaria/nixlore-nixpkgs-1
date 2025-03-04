From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 04:19:43 +0000
Message-ID: <351056.rc1978582246@nixpkgs.nixlore.dev>
In-Reply-To: <351056.patch.35a78bf47961@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.patch.35a78bf47961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978582246
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/elisp.section.md b/doc/languages-frameworks/elisp.section.md
> @@ -0,0 +1,75 @@
> [...]
> +- [NonGNU ELPA](https://elpa.nongnu.org/), and
> +- [MELPA](https://melpa.org/).
> +
> +Nixpkgs provides a comprehensive infrastucture that leverages the contents of these Elisp repositories as Nix packages. Here we will the bulk-updating automation tooling.
> +
> +Inside the `pkgs/applications/editors/emacs/elisp-packages` subdirectory we find the following scripts:
> +
> +- `update-scripts-library.sh`

Should we add "overlay" to its name since it is tightly coupled with `emacs-overlay`?

- `download_packagesets` is tightly coupled with `emacs-overlay`
- What is the use case for `commit_packagesets` without involving `emacs-overlay`?
