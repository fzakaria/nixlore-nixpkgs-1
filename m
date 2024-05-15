From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Wed, 15 May 2024 14:47:41 +0000
Message-ID: <295363.c2112750551@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2112750551
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunately even if it works on a non-Darwin machine, its not too useful to me :(

As there is a problem for you, it's necessary to do proper triage, and then seek a solution in the proper channels.

On the differences in the host. My current (simple) suggestion is to rule out your test in a `aarch64-linux` generic hardware (maybe from a cloud provider). I had it executed at Raspberry Pi, but who knows if there is something else interfering, I don't know.
If problem doesn't appear in generic `aarch64-linux`, as you said, then, would make sense digging into the possibilities of QEMU, Apple hardware, or something else.

Still, I think you should not get discouraged (because you want to run it on Darwin host). If there is a lower abstraction issue, it will creep in on other things as well and not just K3s. If fixed, then, you end up having what you want and also not having some other problems that we don't really understand at this moment.
