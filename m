From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name & format with nixfmt
Date: Fri, 04 Oct 2024 11:57:27 +0000
Message-ID: <342694.c2393538403@nixpkgs.nixlore.dev>
In-Reply-To: <342694@nixpkgs.nixlore.dev>
References: <342694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342694#issuecomment-2393538403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tree-wide migration alone is fine. The diff would be just a sequence of "file X renamed to file Y" plus some deletions on all-packages.nix. Nothing to be worried about.

But migrating **and** formatting is confusing.

If your intention is doing both things in the same PR, then split them in their own commits.
Further, include the formatting commit on `.git-blame-ignore-revs`.
(It is not good to include the migration commit because some human errors can possibly go unnoticed.)
