From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readest: 0.9.38 -> 0.9.40; add TTS dependencies
Date: Tue, 06 May 2025 20:26:30 +0000
Message-ID: <404705.c2855884631@nixpkgs.nixlore.dev>
In-Reply-To: <404705@nixpkgs.nixlore.dev>
References: <404705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404705#issuecomment-2855884631
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So looking at the upstream issues, there appears to be some number of [regressions for Android](https://github.com/readest/readest/issues?q=is%3Aissue%20state%3Aopen%200.9.39), which might be the reason the release was changed to pre-release. This shouldn't really affect us and I indeed don't see anything wrong from testing this.
