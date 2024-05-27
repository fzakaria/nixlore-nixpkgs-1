From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/hooks/python-imports-check-hook: use $python output if existing
Date: Mon, 27 May 2024 11:41:17 +0000
Message-ID: <304741.c2133297650@nixpkgs.nixlore.dev>
In-Reply-To: <304741@nixpkgs.nixlore.dev>
References: <304741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304741#issuecomment-2133297650
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think for python packages the `lib/site-packages` directory tree should always be in `out`. If you want to expose additional executables, use the `bin` output.

What are `$py` / `$python` for then though?
