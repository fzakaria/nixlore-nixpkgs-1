From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Sat, 25 Jan 2025 11:38:41 +0000
Message-ID: <355763.c2613937181@nixpkgs.nixlore.dev>
In-Reply-To: <355763@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#issuecomment-2613937181
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you rebase on the latest copy of master it might introduce the issue for your build which is working. If it continues to work I'm not sure how else the issue could be occurring 

Also sorry to be a pain but your other commits should either be squashed together or prefixed with `semgrep:` (and the bump one formatted like other update commits)
