From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odinlang project fails to build, reason: ld cannot find <static libraries> no such file or directory.
Date: Thu, 02 Jan 2025 11:28:09 +0000
Message-ID: <338972.c2567631288@nixpkgs.nixlore.dev>
In-Reply-To: <338972@nixpkgs.nixlore.dev>
References: <338972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338972#issuecomment-2567631288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. As @spitulax said, this is an issue with the compiler itself, and not Nix. Closing.
(Glad I just used nix-ld, I was looking in the wrong place all that time looking for a fix.)
