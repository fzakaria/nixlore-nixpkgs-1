From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: fix xwidgets dependency
Date: Mon, 04 Nov 2024 23:27:56 +0000
Message-ID: <353716.c2455907331@nixpkgs.nixlore.dev>
In-Reply-To: <353716@nixpkgs.nixlore.dev>
References: <353716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353716#issuecomment-2455907331
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work.  However, I personally prefer adding `withXwidgets` to `passthru` of Emacs, like `withNativeCompilation`, and marking Emacs lisp packages as broken based on that.  Something like `meta.broken = !self.emacs.withXwidgets;`.

Feel free to reopen and reuse this PR.
