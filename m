From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Mon, 13 Jan 2025 19:31:17 +0000
Message-ID: <373263.c2588018745@nixpkgs.nixlore.dev>
In-Reply-To: <373263@nixpkgs.nixlore.dev>
References: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263#issuecomment-2588018745
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I opened https://github.com/NixOS/nixpkgs/pull/373529 to fix the unintended breaking change.
I'm not sure what to do with the release notes: if the module is the backported to 24.11 (the best way to fix ALSA), the release notes can reference `hardware.alsa.enable`, otherwise I would have to move the instructions to the 25.05 ones.
