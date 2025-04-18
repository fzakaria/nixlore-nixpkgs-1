From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Fri, 18 Apr 2025 19:58:38 +0000
Message-ID: <323617.c2816108657@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2816108657
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just coming across this, this is looking good.

A couple of comments, is there a reason you didn't use dynamicuser ? If we can skip creating a user, I think this makes people's machine state simpler.

I don't see any of the hardening options. I don't think it's needed to merge, but it would be a nice to have ?

How are you feeling about the PR, let me know if you have moved on to other things, no problem at all, I understand that working on something without feedback is frustrating. If not, I would love to help you get this merged.
