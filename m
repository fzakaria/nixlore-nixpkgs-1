From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Tue, 19 Mar 2024 22:53:35 +0000
Message-ID: <296751.c2008297874@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2008297874
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: this should be a zero rebuild change because it's all about `passthru` (let's see if ofborg confirms).

Interesting. I am not sure why rebuilds are happening. Somehow, I created the wrong fixed point around `passthru.out`? That might explain why I couldn't fix the store paths issues...

I suppose running nixpkgs-review on Linux is the safest course of action to make sure the rebuilds are the ones we expect (i.e. only the schemes and associated outputs).
