From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.16 -> 1.16.1
Date: Sat, 09 Mar 2024 02:02:07 +0000
Message-ID: <294012.c1986690802@nixpkgs.nixlore.dev>
In-Reply-To: <294012@nixpkgs.nixlore.dev>
References: <294012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294012#issuecomment-1986690802
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the conflict was more about removing the auto-generation script no?

> updating packages individually makes it a bit easier to pick staging vs master

Yeah good point. Maybe packages we know don't need staging can be updated separately, scripted or otherwise.

> rolling back individual packages with git revert when things go wrong.

I can modify the script to generate a commit per change. Although ideally that'll need a separate file for each package otherwise running the perl script again and again will be prohibitively slow.

> I should stop doing it as well.

Sorry didn't mean that! Just think the script makes atleast part of the current state better.
