From: "behoof4mind" <behoof4mind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Wed, 21 Aug 2024 08:57:52 +0000
Message-ID: <331587.c2301528364@nixpkgs.nixlore.dev>
In-Reply-To: <331587@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#issuecomment-2301528364
X-GitHub-Login: behoof4mind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @behoof4mind Thanks for addressing the comments! I'm still wondering about this though:
> 
> > Are these artifacts precompiled? If so, can we not build from source?
> > Also, should we not patch these then with autoPatchelfHook?
> 
> [#331587 (comment)](https://github.com/NixOS/nixpkgs/pull/331587#discussion_r1701343975)

Oh, man. You're right.
I missed the thing that static-tcpdump is precompiled :/

I will make changes, so the dependancy will build by hook 👍
