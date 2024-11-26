From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] manifold: 2.5.1-unstable-2024-11-08 -> 3.0.0
Date: Tue, 26 Nov 2024 16:32:01 +0000
Message-ID: <359194.c2501343478@nixpkgs.nixlore.dev>
In-Reply-To: <359194@nixpkgs.nixlore.dev>
References: <359194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359194#issuecomment-2501343478
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct if compared to the old 2.5.1 release, but
  * The `3.0.0` release is only a few commits after the current `2.5.1-unstable-2024-11-08`, so it is essentially the same, but with the 'round' release number, and providing a `version.h`-header.
  * The _only_ user of manifold currently is openscad-unstable and that now uses the version header.
