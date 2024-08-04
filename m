From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: box86
Date: Sun, 04 Aug 2024 13:40:35 +0000
Message-ID: <330750.c2267547638@nixpkgs.nixlore.dev>
In-Reply-To: <330750@nixpkgs.nixlore.dev>
References: <330750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330750#issuecomment-2267547638
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need armv7 machines for that, just userland that can be ran by aarch64, there's a PR here #318623
> 
> I've been trying to run CS:S dedicated server using it few months ago, box86 worked, can't say that abt CS:S tho, there were warnings about some unimplemented stuff :p
> 
> You just crossbuild things for i686 linux and you can then refer to pkgs.box86 in a module

Did you manage to run the server? 
I was trying to run steam in nixOS but couldn't get it to work (https://github.com/ptitSeb/box86/issues/968)

Was suspecting it was a box86 issue, cuz i was trying in the oracle server with (i think) ARMv8 architecture
