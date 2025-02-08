From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: disable pthread_setaffinity_np test
Date: Sat, 08 Feb 2025 15:07:40 +0000
Message-ID: <380253.c2645771862@nixpkgs.nixlore.dev>
In-Reply-To: <380253@nixpkgs.nixlore.dev>
References: <380253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380253#issuecomment-2645771862
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream?

I thought about that, but from pulseaudios perspective it makes sense to keep this test. Essentially LXC containers break this pulseaudio functionality, but we should still be able to build it in lxc. So I think it's best just to disable the test on our side.
