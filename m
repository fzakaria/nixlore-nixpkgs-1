From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Thu, 16 Jan 2025 21:35:30 +0000
Message-ID: <373263.c2596937159@nixpkgs.nixlore.dev>
In-Reply-To: <373263@nixpkgs.nixlore.dev>
References: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263#issuecomment-2596937159
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still feel like the consensus seemed to be against the merge of the original PR even into `master`. I’d prefer to just revert the original PR entirely to resolve the release notes issue and let the version with the changed interface be reviewed from scratch.
