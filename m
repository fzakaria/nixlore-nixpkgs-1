From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Thu, 21 Dec 2023 19:00:45 +0000
Message-ID: <275384.c1866796208@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1866796208
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I'd thought, the `nixpkgs` rev in my  `flake.lock` happens to be 91a00709aebb3602f172a0bf47ba1ef013e34835. Therefore it should already contain the `buildFHS` changes you submitted not so long ago, @tejing1.

I wonder what else could be causing this issue?
