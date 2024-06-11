From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.9.7 -> 3.0.2
Date: Tue, 11 Jun 2024 16:00:58 +0000
Message-ID: <318848.c2161118700@nixpkgs.nixlore.dev>
In-Reply-To: <318848@nixpkgs.nixlore.dev>
References: <318848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318848#issuecomment-2161118700
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I'm having a hard time trying to reproduce this - it just doesn't happen on my device and I cannot explain why!

The test suite runs in a loop and it has been working for more than 50 iterations!
I ran the build without the VMs and hammered the metrics endpoint yet no crash!

I've [filed this as an issue](https://github.com/haproxy/haproxy/issues/2604) on HAProxy itself as I doubt it is just a NixOS thing.
Feel free to chime in, especially if you can reproduce this repeatedly.
