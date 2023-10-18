From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:40:10 +0000
Message-ID: <261800.c1768172587@nixpkgs.nixlore.dev>
In-Reply-To: <261800@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#issuecomment-1768172587
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @delroth shared this idea on Matrix: https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$CdzV5mNDPxohBv_NMz6zrwmIgTR5EQ3pYoiPn364LpU?via=nixos.org&via=matrix.org&via=nixos.dev

To expand on the rationale: I've noticed that I very commonly have to tell people "this PR seems fine, I'll merge it once ofborg is green". Then I either forget, or I have to context switch at some later point in the future when I hope that ofborg will have completed :-) I'd much rather this be automated to save on that context switch and decrease merge latency.
