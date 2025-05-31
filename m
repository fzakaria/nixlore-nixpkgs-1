From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: bump elisp packages
Date: Sat, 31 May 2025 06:23:33 +0000
Message-ID: <412569.c2924461614@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569#issuecomment-2924461614
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such doc is always on my TODO list but is not ranked high.  The good (bad?) news is that we do not have many newcomers here. 😅  I think it is [better][2] for such doc to live in a markdown file near the update script.

The general idea is that:
- Anyone is welcome to open an elisp bump PR by running `update-from-overlay` script.
- Reviewers are encouraged to verify that the diff is not tampered by reproducing the diff locally using the same emacs-overlay commit.  Currently, specifying an emacs-overlay commit needs to manually [edit][1] the update script first.
- Reviewers are encouraged to test the bumped elisp packages by using those bumped packages in their own Emacs config.
- Anyone is encouraged to fix build failures or report them to upstream, ideally with a minimal reproducing example not using nix.

[1]: https://github.com/NixOS/nixpkgs/blob/55f4e5a13688888bf2f46e68c7feba7d967ab9c3/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay#L13
[2]: https://github.com/NixOS/nixpkgs/blob/be97ad3f91f7222faa395ebb98b67b5bd4bf7499/doc/README.md?plain=1#L14
