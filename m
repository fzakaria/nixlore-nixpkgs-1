From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.1 -> 0.9.2
Date: Tue, 21 Jan 2025 07:40:27 +0000
Message-ID: <374335.c2603867227@nixpkgs.nixlore.dev>
In-Reply-To: <374335@nixpkgs.nixlore.dev>
References: <374335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374335#issuecomment-2603867227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this merged so quickly? @GaetanLepage your own nixpkgs-review result shows `ruff` failing on all darwin architectures. At the bare minimum `ruff` should have been marked as broken initially, or at best the changes from #374697 should have been done here _before_ merging.

This was definitely a mistake on my end.
I got tricked by the number of successfull builds on the darwin side. Turns out, `python312Packages.ruff` was building but not `ruff` itself.
I'm the one to blame on this.

Also, we have merged the fix quite soon but not `nixos-unstable` is blocked and people have the broken `ruff` there. Far from ideal.
My apologies for the inconvenience.
