From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno-cli: init at 1.34.2, bruno: 1.34 -> 1.34.2
Date: Fri, 08 Nov 2024 06:24:01 +0000
Message-ID: <354339.r2422731815@nixpkgs.nixlore.dev>
In-Reply-To: <354339@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339#pullrequestreview-2422731815
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for making progress on this, I learned a few things from it!

Now instead of ~1.4G, it only uses ~200M (in theory thin could be still improved as `bruno` only uses ~100M).

Can you also include https://github.com/NixOS/nixpkgs/pull/354103/commits/56878d144961c7b169703de1af35b132d95a2295?
