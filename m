From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Tue, 28 May 2024 14:59:50 +0000
Message-ID: <305391.c2135449359@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2135449359
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I built the binary but it doesn't seem to pick up ca-certificates:

Very curious! I remember testing curl w/ an earlier rev of this branch and it working OK. Possible I made a mistake, or something shifted since then. In either case this is on my radar to look into when time permits.
