From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Radicle-cli: 0.6.1 -> 1.0.0-rc8
Date: Sat, 04 May 2024 22:23:05 +0000
Message-ID: <301511.c2094468255@nixpkgs.nixlore.dev>
In-Reply-To: <301511@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511#issuecomment-2094468255
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the MR to use 1.0.0-rc8. Upstream also deprecated their github-based mirror (https://github.com/radicle-dev/heartwood is archived), so I changed it to fetchgit from radicle's official repository (rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5) on radicle's official seed (seed.radicle.xyz)
