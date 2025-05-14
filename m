From: "Reboot-Codes" <Reboot-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 14 May 2025 00:01:10 +0000
Message-ID: <406800.c2878213840@nixpkgs.nixlore.dev>
In-Reply-To: <406800@nixpkgs.nixlore.dev>
References: <406800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406800#issuecomment-2878213840
X-GitHub-Login: Reboot-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll have to check the return value (which is zero, otherwise my prompt would be red instead of green) or remove the -q which will print the commit (and then hang for a long time since it does not quit after the first occurrence).

Oh. Sh- okay nope, that's my fault then.

> Arrow was upgraded to 20, caused a build failure in Ceph, and we downgraded it back to 19.

Ah! Okay, so then just wait for hydra to build the new drv. And all good, your explanation made sense; I'll shift my references for qemu to nixpkgs stable; and. that does mean that this is a duplicated issue... sorry.

> Does this answer your question?

100% answers my question, really appreciate ya takin' the time to explain! (Also, sorry about pinging all the maintainers, just wanted to make sure that I did my due diligence.... which. I didn't apparently.) :3

TYSM!
