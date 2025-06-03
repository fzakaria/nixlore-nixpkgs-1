From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqalculate: Make it easier to change gnuplot hardcoding
Date: Tue, 03 Jun 2025 13:53:29 +0000
Message-ID: <412773.c2935366622@nixpkgs.nixlore.dev>
In-Reply-To: <412773@nixpkgs.nixlore.dev>
References: <412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412773#issuecomment-2935366622
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as that would still require users to recompile the package, just for this small change to happen

But the current solution would require this too, right? If I understand correctly, modifying `patchPhase` causes the package to be rebuilt regardless.

> And, as far as the Nixpkgs community is concerned, please change your handle

> And also other packages' meta.maintainers

Already did so in #412853 :)
