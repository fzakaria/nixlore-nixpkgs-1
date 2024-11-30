From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnatPackages: AdaCore 2025 updates
Date: Sat, 30 Nov 2024 22:51:22 +0000
Message-ID: <352856.c2509449866@nixpkgs.nixlore.dev>
In-Reply-To: <352856@nixpkgs.nixlore.dev>
References: <352856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352856#issuecomment-2509449866
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnat12Packages.gnatcoll-core` is fixed. I think we can live with the `gpr2` regressions since `gnatprove` only depends on it for gnat >= 14 where it compiles without issues.
