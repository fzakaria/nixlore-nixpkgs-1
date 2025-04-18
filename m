From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: 2.0.0-unstable-2024-12-25 -> 2.0.0-unstable-2025-04-01
Date: Fri, 18 Apr 2025 20:08:55 +0000
Message-ID: <383102.c2816120100@nixpkgs.nixlore.dev>
In-Reply-To: <383102@nixpkgs.nixlore.dev>
References: <383102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383102#issuecomment-2816120100
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah sorry, i totally broke that one. Can be fixed by just adding `libX11` to `buildInputs`
