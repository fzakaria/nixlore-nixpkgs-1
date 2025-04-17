From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kdePackages: Gear 24.12 -> 25.04, assorted cleanups
Date: Thu, 17 Apr 2025 12:17:32 +0000
Message-ID: <399446.c2812683284@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446#issuecomment-2812683284
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually: https://github.com/NixOS/nixpkgs/pull/66220
the point of ffmpeg-full was `ffplay`, which is now provided by regular `ffmpeg`. So maybe you can drop it...
