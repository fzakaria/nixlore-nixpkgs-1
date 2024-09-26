From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: do not allow webkitgtk for now
Date: Thu, 26 Sep 2024 12:40:50 +0000
Message-ID: <344631.c2376843472@nixpkgs.nixlore.dev>
In-Reply-To: <344631@nixpkgs.nixlore.dev>
References: <344631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344631#issuecomment-2376843472
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacsens in Nixpkgs, including Emacs-30.0.91, are not affected.  Users who override `src` to the latest source code should handle this on their own.  IMHO, merging this PR into Nixpkgs causes rebuilds without much benefits.  emacs-overlay is a good target for this change.
