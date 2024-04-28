From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Release_Schedule?=
Date: Sun, 28 Apr 2024 01:52:44 +0000
Message-ID: <303285.c2081288103@nixpkgs.nixlore.dev>
In-Reply-To: <303285@nixpkgs.nixlore.dev>
References: <303285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303285#issuecomment-2081288103
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we reconsider the schedule, or cancel the release altogether?

NixOS 23.11 was only designed to be secure until its [EOL on 30 Jun 2024](https://endoflife.date/nixos), which isn't likely to change without a huge backport effort, so cancelling the release or delaying it too much is hardly an option.

I believe the schedule for the 24.05 cycle is in a good shape, mainly because we're lucky that the maintainers are leaving near the end of the feature freeze period and, more importantly, after they've finished their work on the subsystems (big thanks to all!). For the upcoming stabilization period, I'm explicitly asking everyone to take their time, since even if we don't have enough fixes, there is always the last resort of [marking packages as broken](https://nixos.github.io/release-wiki/Beta-Phase.html).

That said, as a signatory to [an open letter](https://nixos-users-against-mic-sponsorship.github.io), as someone who [pins Nix to 2.18](https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2057117162) for this cycle, and probably as the second release manager for the 24.11 cycle, I feel helpless in the face of the current situation, even though I hope it will eventually be resolved.
