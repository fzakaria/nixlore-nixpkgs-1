From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 16:02:16 +0000
Message-ID: <314670.r2079683720@nixpkgs.nixlore.dev>
In-Reply-To: <314670@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#pullrequestreview-2079683720
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please put the description in the commit messages (goes for many of the other PRs too).

I think it's OK to just leave the `texinfo` one as-is with the suspicious use of `buildInputs` as that's an orthogonal problem, but if you are feeling motivated you could add a `strictDeps = true` and see if `nativeBuildInputs` is better (simulating cross).
