From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruri: init at 3.8
Date: Sat, 12 Apr 2025 11:20:15 +0000
Message-ID: <398079.r2762141811@nixpkgs.nixlore.dev>
In-Reply-To: <398079@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079#pullrequestreview-2762141811
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Swap the order of the two commits: first update maintainer-list.nix, then init package.  Otherwise the init commit will use an undefined attribute.
