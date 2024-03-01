From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 01 Mar 2024 15:26:15 +0000
Message-ID: <280326.c1973385055@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1973385055
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6.8-rc something
> 
> (It should work for 6.7 and above that)

Guess I found my issue and found more of them.

I was using the 6.6 lts, tried to compile with version 6.7 and everything boots corectly, but when I try to load the nvidia gpu using nouveau doing anything vulakn related it freezes my whole system.

Most likelly a problem with my nvidia optimus laptop.
