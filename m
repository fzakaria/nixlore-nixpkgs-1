From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] hydrus: 554 -> 557
Date: Fri, 05 Jan 2024 15:07:34 +0000
Message-ID: <278943.c1878821691@nixpkgs.nixlore.dev>
In-Reply-To: <278943@nixpkgs.nixlore.dev>
References: <278943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278943#issuecomment-1878821691
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport due to hydrus historically struggling to migrate its state across too large version gaps.

@ofborg build hydrus hydrus.passthru.tests
