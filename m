From: "Genei180" <Genei180@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: what(): No such node (root.devices) on Switch
Date: Mon, 31 Mar 2025 13:44:17 +0000
Message-ID: <394003.c2766281520@nixpkgs.nixlore.dev>
In-Reply-To: <394003@nixpkgs.nixlore.dev>
References: <394003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394003#issuecomment-2766281520
X-GitHub-Login: Genei180
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Thanks a lot.
Somewhat of a Facepalm moment, sorry I didn't know there was a Special Upgrade Process to Follow :/
Even more Intrestingly the Package worked, then got Replaced somehow by my Stupidity with one that Causes the Bug.

Somehow the Upgrade Process itself was not even Possible, and I apparently managed too mess up the Nix Store.
`error: path '/nix/store/8i5crirqzfqc33qvhy5w1p73ikhs3359-linux-6.12.21-modules-shrunk/lib' is not in the Nix store`

Which got resolved when setting the Flake Channel from Unstable to Stable.
Didn't know this was a Possibility in Flakes and still have a lot to learn. 

The Problem is Resolved, and Sunshine works as expected again, it even restored the Old Login Credentials etc...
Running the same as before without changing the Config itself (just the Flake).
I don't Fully understand the why, but its resolved now.

Thanks a lot for your Help, and sorry for bothering you with such banalitys.
