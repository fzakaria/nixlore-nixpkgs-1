From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra package isn't running on macOS?
Date: Wed, 17 Jul 2024 21:21:18 +0000
Message-ID: <327500.c2234338934@nixpkgs.nixlore.dev>
In-Reply-To: <327500@nixpkgs.nixlore.dev>
References: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500#issuecomment-2234338934
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, @roblabla, do you have Rosetta 2 installed?

If I'm not mistaken running `pgrep -q oahd` and `arch -arch x86_64 uname -o -m` would be good indicators.
On my machine without Rosetta `pgrep` does not return a PID and arch errors with `arch: posix_spawnp: uname: Bad CPU type in executable`
