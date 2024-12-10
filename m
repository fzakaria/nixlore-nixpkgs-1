From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] treewide/nixos: remove `with lib;` part 6
Date: Tue, 10 Dec 2024 19:51:53 +0000
Message-ID: <337780.r2492763728@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780#pullrequestreview-2492763728
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Two commits to drop. I didn't find any defects in the code itself. The new script is substantially higher quality.

@Stunkymonkey, when you drop them, please rebase on to master to so that we can try to find issues like https://github.com/NixOS/nixpkgs/pull/363775 / https://github.com/NixOS/nixpkgs/issues/363768.

Do you have a root cause for why that issue occurred? Was it a time-of-script-run-to-time-of-merge problem?
