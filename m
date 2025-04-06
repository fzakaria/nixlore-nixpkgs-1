From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 20:10:23 +0000
Message-ID: <396416.c2781628779@nixpkgs.nixlore.dev>
In-Reply-To: <396416@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#issuecomment-2781628779
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do a git rebase to remove "fixup" commits:
- style: comply to nix fmt
- emacs: fix condition for knownVulnerabilities
