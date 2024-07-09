From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Tue, 09 Jul 2024 17:45:49 +0000
Message-ID: <325844.c2218309849@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2218309849
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I didn’t pick up on that at all. That’s cursed. There are other weird flaky test failures too, although if the `out/Release/node` thing was mitigated it’d probably be easier to fix them whack‐a‐mole style.

Seems best to unblock Darwin builds for now and try to address this more properly during a later `staging` cycle?
