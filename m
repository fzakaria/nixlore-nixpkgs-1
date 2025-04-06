From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.32.52 -> 2.32.54
Date: Sun, 06 Apr 2025 13:18:27 +0000
Message-ID: <395227.r2745142553@nixpkgs.nixlore.dev>
In-Reply-To: <395227@nixpkgs.nixlore.dev>
References: <395227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395227#pullrequestreview-2745142553
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change itself is correct - however, since https://github.com/NixOS/nixpkgs/pull/393386 sdl2-compat became a mass rebuild. Merging it to master might be problematic. This might have to target staging/staging-next, i'll have to check procedures here.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
