From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: disable on PowerPC (no Altivec, build fails)
Date: Sun, 21 Jan 2024 07:01:28 +0000
Message-ID: <279475.r1835163832@nixpkgs.nixlore.dev>
In-Reply-To: <279475@nixpkgs.nixlore.dev>
References: <279475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475#pullrequestreview-1835163832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good overall! Next time, when you make changes that affect platforms not supported by hydra, cc maintainers manually, as ofborg won't do it for you (I ran into this PR by chance).
