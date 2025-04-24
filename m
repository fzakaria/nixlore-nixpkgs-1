From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pygame{,-ce}: unbreak on darwin
Date: Thu, 24 Apr 2025 05:36:44 +0000
Message-ID: <401206.r2789776512@nixpkgs.nixlore.dev>
In-Reply-To: <401206@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206#pullrequestreview-2789776512
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for tackling this! I do not have the hardware to test darwin, but if you say this is a fix i'll trust you. Diff looks fine to me, though ideally we should eventually just migrate pygame to use sdl3 consistently instead of using sdl2 consistently as it is now. But that is a different project that needs some upstream fixes both on sdl2-compat and pygame.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
