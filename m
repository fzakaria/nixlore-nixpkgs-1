From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: migrate to pkgs/by-name
Date: Fri, 06 Dec 2024 14:55:46 +0000
Message-ID: <359552.r2485054734@nixpkgs.nixlore.dev>
In-Reply-To: <359552@nixpkgs.nixlore.dev>
References: <359552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359552#pullrequestreview-2485054734
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, we didn't do move-only PRs at some point - but that might have changed. 

Additionally, if we move a package, I think it would be preferable to move it and then rename it in a separate commit to make git notice that it's a moved file only, thus keeping history.
