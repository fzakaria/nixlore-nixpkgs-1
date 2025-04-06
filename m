From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 20:43:09 +0000
Message-ID: <396416.r2745268669@nixpkgs.nixlore.dev>
In-Reply-To: <396416@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#pullrequestreview-2745268669
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overall diff looks good!

However, I think how to organize these two commits can be improved.  Currently, there are changes and indent errors done in the first commit and reverted in the second commit.  This should be fixed.

I also think it is much better to put the `emacs: allow specifying meta in sources` as the first commit.
