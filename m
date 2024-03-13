From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Wed, 13 Mar 2024 22:35:04 +0000
Message-ID: <291134.r1935326691@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#pullrequestreview-1935326691
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM, but I still can't successfully test out kikit on this branch because it doesn't have the latest changes from master.

I tried checking out this PR locally and rebasing on top of the latest in `master` and got a conflict in pkgs/development/libraries/log4cplus/default.nix that I'm stumped by.

Reviewed-by: jfly <jfly@users.noreply.github.com>
