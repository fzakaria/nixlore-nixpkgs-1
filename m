From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 13:08:45 +0000
Message-ID: <347769.c2407382124@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2407382124
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it builds on aarch64-linux for me

Weird, I can't get it to build on my machine. Seems like it just times out after `Cleaning... 0 files.`.

> > Just using remote builders to ssh build from a different machine. I tested with personal laptop and the darwin community builder.
> 
> Probably I'm misunderstanding ssh building, but when you start a review on your darwin machine, it builds fine. However starting a review on your linux machine that ssh-es into your darwin machine, the build fails.

Yeah, just seems weird that remote builders still get the ditto error after the change. Looks like it's in the actual build phase and not after the rebuild command. I can play around with it some later.
