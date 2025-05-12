From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suyu: drop
Date: Mon, 12 May 2025 20:15:02 +0000
Message-ID: <406504.c2873863449@nixpkgs.nixlore.dev>
In-Reply-To: <406504@nixpkgs.nixlore.dev>
References: <406504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406504#issuecomment-2873863449
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suyu has a self-hosted official clearnet forge, which is a slight different situation to torzu. However it is also subject to the DMCA https://gbatemp.net/threads/nintendo-takes-down-yuzu-based-emulators-including-suyu-sudachi-torzu-uzuy-and-nuzu.658222/

We could cherry pick it, but IMO there is little functional difference between that and just merging the two PRs separately. The latter also preserves attribution better, and enables the two cases to be considered independently.
