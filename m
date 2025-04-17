From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdePackages: Gear 24.12 -> 25.04, assorted cleanups
Date: Thu, 17 Apr 2025 12:15:50 +0000
Message-ID: <399446.c2812677673@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446#issuecomment-2812677673
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the rule to not depend on ffmpeg-full in tree?

Kindof. The specifics are in https://github.com/NixOS/nixpkgs/issues/271863. My understanding is, ffmpeg-full is acceptable if there is good reason for it. Either way, `kdenllive` depended on ffmpeg-full even before this. Whether it can be dropped, i don't know.
