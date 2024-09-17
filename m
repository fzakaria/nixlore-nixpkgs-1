From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 08:42:46 +0000
Message-ID: <342481.c2354908048@nixpkgs.nixlore.dev>
In-Reply-To: <342481@nixpkgs.nixlore.dev>
References: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481#issuecomment-2354908048
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test that in a bit (had to re-download the entire server for some reason), but one issue is that I don't think this can be used to run multiple servers on the same machine, as steamcmd, when it's not installing into a different directory (which I believe is necessary for `app_run` to work, otherwise it gives me a "Missing configuration" error) only allows for one copy of the game on the same machine.

The "Missing configuration" error might affect the version installed in "~/.steam" too, though, I will report back on that in a bit.
