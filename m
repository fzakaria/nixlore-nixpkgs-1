From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Fri, 17 Jan 2025 07:26:57 +0000
Message-ID: <373263.c2597598346@nixpkgs.nixlore.dev>
In-Reply-To: <373263@nixpkgs.nixlore.dev>
References: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263#issuecomment-2597598346
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there was ever any consensus. Some people that were not ALSA users, logically, commented against merging.
That was also before realising that removing the `sound` options and switching to pipewire by default broke ALSA even after following the migration instructions in the 24.05 release notes.
