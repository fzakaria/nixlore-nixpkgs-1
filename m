From: "evverx" <evverx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Sun, 24 Mar 2024 09:40:15 +0000
Message-ID: <298069.c2016751504@nixpkgs.nixlore.dev>
In-Reply-To: <298069@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#issuecomment-2016751504
X-GitHub-Login: evverx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we do not typically use unstable versions unless cherry-picking patches becomes too much of a pain. And backporting such a significant version bumg to a stable NixOS version would require serious evaluation that I do not think is feasible with the resources we have

Got it. Thanks!

In terms of evaluation relatively recently I set up the CI upstream where various things are tested with all sorts of tools. It even compiles on 32-bit and big endian machines there. It hasn't been fully set up yet (https://github.com/avahi/avahi/issues/540) and I have to run some things outside of the avahi repository but hopefully it should help to get to the point where it's safe to pull the master branch and roll it out.

(It's all a bit chaotic with moving avahi to another organization, setting things up and so on. Sorry about that!)
