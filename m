From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xonsh: 0.19.3 -> 0.19.4
Date: Fri, 28 Mar 2025 08:14:14 +0000
Message-ID: <393527.c2760512887@nixpkgs.nixlore.dev>
In-Reply-To: <393527@nixpkgs.nixlore.dev>
References: <393527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393527#issuecomment-2760512887
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the changelog url needs fixing, should be https://raw.githubusercontent.com/xonsh/xonsh/refs/tags/0.19.4/CHANGELOG.rst

Or, `"https://raw.githubusercontent.com/xonsh/xonsh/refs/tags/${version}/CHANGELOG.rst"` (maybe not raw, not sure). Either way, current changelog meta field is broken. Not a blocker though, imo.
