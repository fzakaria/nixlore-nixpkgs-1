From: "Srylax" <Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fido2-manage:_0-unstable-2024-11-22_=E2=86=92_0?= =?utf-8?q?-unstable-2025-06-06?=
Date: Thu, 26 Jun 2025 19:06:12 +0000
Message-ID: <420213.c3009628766@nixpkgs.nixlore.dev>
In-Reply-To: <420213@nixpkgs.nixlore.dev>
References: <420213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420213#issuecomment-3009628766
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating it. I had it in my backlog but did not get to it.
😆 so now there's a total of two people using this package.

They changed the `x-terminal-emulator` stuff to look at `$TERM`. I am a little uncertain if we should still include Xterm.
I do not like the dependency on Xterm. As is, `$TERM` gets preferred, but it is still a dependency.
