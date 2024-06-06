From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: 0.8.0 -> 0.9.0
Date: Thu, 06 Jun 2024 21:30:20 +0000
Message-ID: <316931.c2153439239@nixpkgs.nixlore.dev>
In-Reply-To: <316931@nixpkgs.nixlore.dev>
References: <316931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316931#issuecomment-2153439239
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a bunch of `sqlite3.OperationalError: database is locked` test failures for the cpu version, could be because of xdist and the fact that this host has 96 threads
