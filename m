From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Sat, 31 May 2025 05:46:37 +0000
Message-ID: <410404.c2924391949@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2924391949
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what a profile has to do with it... this was a code signing change, I thought. On master, if I build `nix build .#firefox-devedition-bin` and `open result/Applications/Firefox\ Developer\ Edition.app` it will just crash with a `EXC_CRASH (SIGKILL (Code Signature Invalid))` exception. I'm not launching the binary directly, just opening the application from the dock or the open command. 

Can you test `devedition` maybe its something that needs to be done with that.
