From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.primecountpy|pplpy: fix cython_3
Date: Sat, 20 Jan 2024 12:02:26 +0000
Message-ID: <282301.c1902076881@nixpkgs.nixlore.dev>
In-Reply-To: <282301@nixpkgs.nixlore.dev>
References: <282301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282301#issuecomment-1902076881
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not migrating to cython_3 at this moment. I will do it once Sage is upgraded. The reason is that, while some Sage 10.0 tests fail, at leaat it builds with the old cython. Sage 10.2 will budild with Python 3.
