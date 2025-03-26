From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Wed, 26 Mar 2025 15:59:06 +0000
Message-ID: <393213.c2754935480@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2754935480
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a simple way to reproduce the issue from https://github.com/NixOS/nixpkgs/issues/389038 with Haskell?

The reproducer is one line of code (happens to every Haskell program including hello world), see the issue. I'm not sure how you can override the CC it's using to not have to rebuild a ghc to confirm though. Would have to do some light reading and debugging. I remember writing some hacks involving `bear intercept` last time i was looking at Haskell linking problems in order to yoink the commands it was running.

If it's valuable to this cause, I have a fast work machine; I could bootstrap a ghc overnight and find out!
