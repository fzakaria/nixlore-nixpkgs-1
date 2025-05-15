From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/sdl: add members, adopt and drop packages
Date: Thu, 15 May 2025 07:47:55 +0000
Message-ID: <407049.r2842627701@nixpkgs.nixlore.dev>
In-Reply-To: <407049@nixpkgs.nixlore.dev>
References: <407049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407049#pullrequestreview-2842627701
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The adoptions and drops look fine.
feature freeze ping probably doesn't hurt, though i don't expect we'll have much to say. SDL affects mostly leaf packages which are either obviously broken or just work, and most of the "dangerous" (potentially breaking) changes happened already, so 25.05 -> 25.11 should be mostly stable wrt SDL.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
