From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sat, 11 Jan 2025 08:05:28 +0000
Message-ID: <370895.c2585140122@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#issuecomment-2585140122
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcff431ba53a2aec882993bfc95a96fd926b6fec `pre-commit: replace git with gitMinimal` caused a minor eval test failre. Proposed a fix as:
- https://github.com/NixOS/nixpkgs/pull/372859
