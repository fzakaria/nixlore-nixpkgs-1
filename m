From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 25 Oct 2024 09:07:57 +0000
Message-ID: <351056.rc1816309286@nixpkgs.nixlore.dev>
In-Reply-To: <351056.r2394605834@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.r2394605834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816309286
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix

Elisp update presumably includes breaking changes which are not allowed now: https://github.com/NixOS/nixpkgs/issues/339153.

Also, we should not update elisp packages from emacs-overlay now given that melpa update has been [broken][2] since [the last update][1].

In addition, we are allowed by @ vcunat to merge elisp updates directly into staging-next during its first couple days.

[1]: https://github.com/NixOS/nixpkgs/pull/348670
[2]: https://github.com/NixOS/nixpkgs/issues/349791
