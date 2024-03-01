From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 01 Mar 2024 20:07:20 +0000
Message-ID: <280326.c1973838735@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1973838735
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am on a laptop as well
> I would say try to make a generation where nvidia drivers aren't there in the first place and see what happens 

Well I have found what the big issue with my laptop is, kernel 6.7 and up are broken on it and make it unable to shutdown at all, seems a problem with mesa and my cpu which is why loading nouveau breaks it also.

Tried to install arch to get it all working but then realized that 6.7 kernel is completely broken on my laptop.

Just the kind of luck I have.
