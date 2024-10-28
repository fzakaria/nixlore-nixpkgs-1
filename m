From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 21:00:13 +0000
Message-ID: <351977.c2442618938@nixpkgs.nixlore.dev>
In-Reply-To: <351977@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977#issuecomment-2442618938
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which I fundamentally do not think should be applied without much stronger justification.

I am not entirely sure about the inner workings, though I suspect that as it's in the kernel docs for sched-ext, without it `sched-ext` may not function as intended. (just a guess)
