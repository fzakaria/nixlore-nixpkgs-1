From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Thu, 08 May 2025 15:35:20 +0000
Message-ID: <404323.c2863481733@nixpkgs.nixlore.dev>
In-Reply-To: <404323@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#issuecomment-2863481733
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github is now returning a 500 when trying to submit any review...

Anyways: I'd love to approve once github cooperates.

Message i was about to submit:
Thanks! I successfully built my system configuration against this PR.
We want to check correctness in our builds, not stylistic choices of upstream packages. As such, i feel this is much more appropriate now. I also would feel confident with a merge: Any hard failure caused by this now will point to an actual issue with udev rules (which probably didn't behave correctly to start with).
