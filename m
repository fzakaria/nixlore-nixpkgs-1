From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Sat, 26 Jul 2025 12:31:29 +0000
Message-ID: <382355.c3121746046@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3121746046
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally we try to use source builds instead of blobs wherever possible, so ideally we can build the firmware with Nix, and ensure it matches the one checked in the repository as part of the build.

Yes, that's completely fine. The reason I flagged a problem here is that people who use Glasgow via Nix would potentially get a blob that's different from what everyone else uses, and I would not know this because I would reasonably assume that the source tree is used as-is.

> I think this can be left for a followup PR though, we aren't using the bundled ihex before this PR either.

Yes, I wanted to inform you of the issue since you're a new maintainer. I'm not suggesting it to be a blocker for this PR.
