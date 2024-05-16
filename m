From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Thu, 16 May 2024 02:15:31 +0000
Message-ID: <307123.c2113852703@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#issuecomment-2113852703
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @qbit @Mic92
> > I noticed there is a bug, caused by line 110 and maybe 50?: RootDirectory = "/run/shiori";
> > (in my defense one of the OG lines not my addition teehee)
> > Upon rebooting the computer, shiori can't find anything from BindReadOnlyPaths.
> 
> Sounds like implementing a [NixOS test](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests) would be useful to make sure this doesn't happen.

can i upload the test on this same PR?
