From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: remove package
Date: Mon, 20 May 2024 22:03:24 +0000
Message-ID: <312795.c2121289899@nixpkgs.nixlore.dev>
In-Reply-To: <312795@nixpkgs.nixlore.dev>
References: <312795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312795#issuecomment-2121289899
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Docs are too much already. Counter intuitively, the longer the docs, the worse it is. People just won't read it. I think, K3s docs has to be refactored already, and information from Wiki included. We should strive to keep things simple. Unfortunately, thinking is hard and the bias is to make it complicated.

Yeah, I am happy to help on the documentation front. Probably an issue or such to track ideas, whose working on what, and progress? 

> Yes, once release happens we should delete all K3s versions that exist in `nixos-stable` but the latest. And add the aliases warnings (for those versions).

This is one point where I disagree on the process given those branches still receive upstream support, but something we can discuss as part of any documentation update work. 

> @wrmilling Keep cool about this tiny detail of alias. Let's just follow the usual procedure so that we remember this next time. It is not like this is life changing, it is not, but if we forget here, we forget later too when it may matter. So, I suggest to see it as an opportunity of learning. [I always forget about it too.]

No sweat from me on this, all good. 

> I will propose the alias PR.
> 
> Also, thanks for the help in upkeep. Your presence, as the presence of our other maintainers, are always appreciated. It's important to have you guys here, particularly to stop me from merging dumb shit too often. :-)

:+1: :100:
