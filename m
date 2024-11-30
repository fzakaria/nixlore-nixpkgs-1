From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ant: introduce `ant.home`, change ant home to $out/share
Date: Sat, 30 Nov 2024 21:08:55 +0000
Message-ID: <358204.r2471165027@nixpkgs.nixlore.dev>
In-Reply-To: <358204@nixpkgs.nixlore.dev>
References: <358204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358204#pullrequestreview-2471165027
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Were [some changes](https://github.com/NixOS/nixpkgs/commit/e7dd65f541d1bf58c0cb35323216c5b9bc3a1d8a) lost in a rebase? `processing` does not build since the `ant.home` at `${ant}/share/ant` does not exist.
