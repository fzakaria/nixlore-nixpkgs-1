From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Sun, 10 Mar 2024 16:09:33 +0000
Message-ID: <294725.c1987281287@nixpkgs.nixlore.dev>
In-Reply-To: <294725@nixpkgs.nixlore.dev>
References: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-1987281287
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The macOS support for NixOS tests only adds support for running them but not building them.  You still need access to a Linux builder to build those tests.
