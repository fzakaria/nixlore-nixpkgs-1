From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: fix broken symlink from doc to out
Date: Sat, 08 Feb 2025 21:43:33 +0000
Message-ID: <380425.c2645954722@nixpkgs.nixlore.dev>
In-Reply-To: <380425@nixpkgs.nixlore.dev>
References: <380425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380425#issuecomment-2645954722
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink is in the `doc` output and its target is in `out`, so I think the dependency goes the other way. But I'd be happy to just remove the symlink as well.
