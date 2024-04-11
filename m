From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Thu, 11 Apr 2024 19:35:41 +0000
Message-ID: <303157.c2050385718@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2050385718
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started bisecting and suspiciously, everything was green so I reset to the known-bad commit, rebuilt, restarted my computer and now it seems to work reliably?
And your command also works reliably? And canary as well?
Weird, maybe some other thing was corrupt.. state, on my system, unbelievable!! :D
Gonna leave this issue open for a bit to see whether I get an issue again (or if someone else has the same problem) but will close if it doesn't reappear.
