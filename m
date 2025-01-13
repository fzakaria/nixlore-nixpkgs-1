From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Mon, 13 Jan 2025 11:42:27 +0000
Message-ID: <373263.c2586881487@nixpkgs.nixlore.dev>
In-Reply-To: <373263@nixpkgs.nixlore.dev>
References: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263#issuecomment-2586881487
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can revert the PR on master for now: I'll make a new one with release notes for 25.05.
I'm thinking about leaving `hardware.alsa.enablePersistence` and starting a new ALSA module under a different namespace, like `programs.alsa`.
