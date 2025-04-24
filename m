From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Thu, 24 Apr 2025 08:39:12 +0000
Message-ID: <399404.c2826815167@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2826815167
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador mostly to give this time to stabilize before the stable branchoff. I definitely think we need good berry V3/v4 tooling in the upcoming stable release, the amount of software needing it won't get smaller.

I also had a chat with @winterqt about whether to land this in the Nix/NixOS Matrix channel yesterday, and didn't read @Ma27's review on wanting to do a deeper review and wishing to block until then.

Happy to react on any requested changes / issues that might surface, but I see little reason to block this PR in the meantime.
