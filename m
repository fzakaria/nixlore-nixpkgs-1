From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17
Date: Fri, 08 Nov 2024 17:43:06 +0000
Message-ID: <354497.c2465414758@nixpkgs.nixlore.dev>
In-Reply-To: <354497@nixpkgs.nixlore.dev>
References: <354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354497#issuecomment-2465414758
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It builds on the very latest master again btw, my money is on https://github.com/NixOS/nixpkgs/commit/7701a9e6c64005200573958e71ee43852dc65f20.~~

I should clarify, I had a cached derivation for the non-haskell state and the test is just flaky.
I'd say we just disable it @wolfgangwalther and report it upstream.
