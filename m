From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] fsautocomplete: 0.73.2 -> 0.75.0
Date: Fri, 13 Dec 2024 15:03:16 +0000
Message-ID: <364736.c2541651123@nixpkgs.nixlore.dev>
In-Reply-To: <364736@nixpkgs.nixlore.dev>
References: <364736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364736#issuecomment-2541651123
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, yes if sdk6, sdk7 were removed in 24.11 release otherwise need to research implication.

not removed, but they are marked insecure, so we've generally been backporting things that remove the insecure dependencies.

I would generally consider 0.x version upgrades to be okay to backport.  I just wanted to check.
