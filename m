From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnzbd: Add configurability of state directory owner and firewall
Date: Fri, 02 Feb 2024 16:58:35 +0000
Message-ID: <281000.r1859738470@nixpkgs.nixlore.dev>
In-Reply-To: <281000@nixpkgs.nixlore.dev>
References: <281000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281000#pullrequestreview-1859738470
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rebase and squash your commits (or even better: split them to atomic changes (`mkIf`-ying `user`/`group` creation, using `StateDirectory`, add `openFirewall`).

I'm not sure I see the usefulness of having `cfg.stateDirectoryMode`: who needs to look  at Sabnzbd's state files other than itself?
