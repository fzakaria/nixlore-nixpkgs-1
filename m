From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.depyf: 0.18.0 -> 0.19.0
Date: Thu, 08 May 2025 09:39:25 +0000
Message-ID: <405165.c2862416404@nixpkgs.nixlore.dev>
In-Reply-To: <405165@nixpkgs.nixlore.dev>
References: <405165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405165#issuecomment-2862416404
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails with:

Reading the documentation at https://docs.python.org/3/library/bdb.html it almost feels like raising the `bdb.BdbQuit` exception is a legit way how to end the debugger.
