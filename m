From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 07 Mar 2025 01:32:13 +0000
Message-ID: <351056.rc1984271998@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978582246@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1984271998
X-GitHub-Login: AndersonTorres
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

> What is the use case for commit_packagesets without involving emacs-overlay?

Whether the packageset is obtained by downloading from emacs-overlay or by local generation, committing it to Nixpkgs follows the same steps: commit the file only when it is modified.
