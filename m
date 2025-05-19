From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-{,jre-}bin-23: drop, open{jdk,jfx}23: drop
Date: Mon, 19 May 2025 16:33:31 +0000
Message-ID: <403247.c2891631688@nixpkgs.nixlore.dev>
In-Reply-To: <403247@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247#issuecomment-2891631688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openjfx23` needs to be dropped in favor of `openjfx24`. In fact this should have been done as part of the update to JDK 24 already (the part where the default is moved).
