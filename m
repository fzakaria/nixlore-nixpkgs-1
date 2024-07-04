From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Thu, 04 Jul 2024 15:01:28 +0000
Message-ID: <323675.c2209188930@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2209188930
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah we can't have it perfectly working, but we can at least have it usually-mostly-working, as long as your nixpkgs libc is ~newer than your drivers.

_Unlesss_ maybe we mess around with the dynamic loader. I'm still comprehending the implications of https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1995469926. Is there a separate issue to track `/usr/lib` and `/etc/ld.so.cache` for driver loaders?
