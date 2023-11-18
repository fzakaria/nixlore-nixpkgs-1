From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: Fix static compilation
Date: Sat, 18 Nov 2023 23:41:15 +0000
Message-ID: <268220.c1817678762@nixpkgs.nixlore.dev>
In-Reply-To: <268220@nixpkgs.nixlore.dev>
References: <268220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268220#issuecomment-1817678762
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But when I try `nix-build -A pkgsCross.x86_64-freebsd.cmospwd` it's infinite recursion, am I doing something wrong?
