From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libftdi1: fix build with swig 4.3.0
Date: Sat, 14 Dec 2024 11:04:58 +0000
Message-ID: <364816.c2543058351@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816#issuecomment-2543058351
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 55 packages failed to build:
> 
> That's suspicious. I'll re-run and check the base branch.

Same result. Only now did I notice that this targets staging-next. It seems that branch is just that broken now.

Since it's not that many rebuilds, I think you can mark this PR as a draft, re-target onto master, and then un-draft. (Temporarily using draft should prevent mass notifications.)
