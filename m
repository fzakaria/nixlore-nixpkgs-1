From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libapparmor: fix static
Date: Sun, 27 Apr 2025 19:22:08 +0000
Message-ID: <402344.r2797721348@nixpkgs.nixlore.dev>
In-Reply-To: <402344@nixpkgs.nixlore.dev>
References: <402344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402344#pullrequestreview-2797721348
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ok, turns out the parser is indeed broken on static, but not due to missing python libs. Seeing as this blocks static, you got my approval. The parser needs looking into, but that only affects actual apparmor deployments, not transient dependents.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
