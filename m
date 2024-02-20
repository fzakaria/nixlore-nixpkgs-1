From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-run
Date: Tue, 20 Feb 2024 21:38:49 +0000
Message-ID: <289232.c1955160712@nixpkgs.nixlore.dev>
In-Reply-To: <289232@nixpkgs.nixlore.dev>
References: <289232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289232#issuecomment-1955160712
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, seems problem caused by overlays indeed, but in diff i do not see any changes which may cause this kind of problem.

diff is in attachment
[steam-run.diff.gz](https://github.com/NixOS/nixpkgs/files/14351395/steam-run.diff.gz)
