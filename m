From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: fix cffi version
Date: Thu, 08 Feb 2024 01:51:28 +0000
Message-ID: <286980.r1869137849@nixpkgs.nixlore.dev>
In-Reply-To: <286980@nixpkgs.nixlore.dev>
References: <286980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286980#pullrequestreview-1869137849
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apparently upstream changed the constraint just a few weeks ago in https://github.com/coin-or/python-mip/pull/366.

Changes look good to me, tests report no issues. Thank you for noticing the change!

Reviewed-by: nessdoor <nessdoor@users.noreply.github.com>
