From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 26 Nov 2024 15:52:43 +0000
Message-ID: <332699.r2446124955@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#pullrequestreview-2446124955
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[I did manage to deploy it, based on the test](https://github.com/Programvareverkstedet/pvv-nixos-config/tree/892e3e4d6f1aa95561d8f7416101b0b6d8720eed/hosts/kvernberg/services/pvvvvvv), and I think the overall structure of the options is good! Great job! Most of the weird structure comes from taler itself.

There are some practical issues, like some of the tooling not working out of the box. (#357535) is one change to address this.

For future work, I think some manual section that details the imperative steps required to get it running would be nice.
The upstream docs could be difficult for someone to "translate" without being pretty well-versed with NixOS.

There's also a lot of - uncommon - patterns around. I commented on some of it, but a lot of the usage of `internal` especially seem very non-standard/non-obvious. I would like some explanation around why this is used so much (maybe I missed somewhere in the thread, though. If so; apologies!).

I would consider the systemd unit restarting stuff at least a blocker for merge

I haven't tried deploying libeufin-nexus, or the merchang backend, so I can't comment too much on that.

And of course, overall good job! Thanks for doing this!
