From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-{,jre-}bin-23: drop, open{jdk,jfx}23: drop
Date: Mon, 12 May 2025 06:57:03 +0000
Message-ID: <403247.c2871106319@nixpkgs.nixlore.dev>
In-Reply-To: <403247@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247#issuecomment-2871106319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to drop openjdk 23 first, it depends on temurin for building.
