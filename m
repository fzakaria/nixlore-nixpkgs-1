From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Wed, 02 Oct 2024 02:28:26 +0000
Message-ID: <330595.c2387512135@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2387512135
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which seems unnecessary; the version not used by default for emacsPackages should be relegated to the emacs-overlay

Melpa Stable tracks the most recent tagged version for each package, while Melpa-Unstable tracks the HEAD.
It is generally recommended to use the Unstable.
On the other hand, we should update Elisp packages more often - a hell of a work given that it mass-rebuilds.
