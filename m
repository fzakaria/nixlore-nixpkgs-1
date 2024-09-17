From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs30: init
Date: Tue, 17 Sep 2024 02:09:26 +0000
Message-ID: <342408.rc1762179599@nixpkgs.nixlore.dev>
In-Reply-To: <342408.patch.b585a1d35ee8@nixpkgs.nixlore.dev>
References: <342408@nixpkgs.nixlore.dev> <342408.patch.b585a1d35ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342408#discussion_r1762179599
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

What about adding Emacs 30 into the master branch first and then doing the refactor targeting the staging branch?  It may have a "worse" git history but Emacs 30 will reach the unstable branch sooner.
