From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 11:58:03 +0000
Message-ID: <342481.c2355506541@nixpkgs.nixlore.dev>
In-Reply-To: <342481@nixpkgs.nixlore.dev>
References: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481#issuecomment-2355506541
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not really the correct solution, the correct solution is to figure out why steamcmd isn't working and fix that, because newer games will also use different runtimes that require different kinds of setup, and Steam is the only thing in the chain that knows the right way to start each one.
