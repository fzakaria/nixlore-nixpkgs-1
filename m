From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/komga: add service hardening and misc format changes.
Date: Sat, 02 Mar 2024 00:23:48 +0000
Message-ID: <292477.c1974127007@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477#issuecomment-1974127007
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about the `SystemCallFilter` without digging a bit more and testing myself, but the rest of the hardening appears fine at first glance. One bit of feedback so far:

been using this for a fair while now, haven't been able to find issues but of course my use case isn't all use cases.
if you can suggest a more conservative replacement or more concrete reason to remove it entirely I'd appreciate it!

taking a better look myself I am also unsure of it, but not sure what set would be a better fit right now. the system I run this on has died between the time of making the PR and now so I'm unable to go and test :sweat: should be back in a couple days..

> Just as you don't need to be a maintainer to create this PR, neither does someone else in the future. If you really want the ping, feel free to add yourself, as the purpose of that is in fact to get pings about issues/PRs. If you find that you're not available to maintain in the future, you can send a PR to remove yourself as well - maintainership is fluid.

May as well then, don't want to make changes then disappear when they create issues after all, just nerves I guess, I don't wanna get in anyone's way

thanks again!
