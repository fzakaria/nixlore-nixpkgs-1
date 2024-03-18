From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thrift: 0.18.1 -> 0.20.0
Date: Mon, 18 Mar 2024 20:52:08 +0000
Message-ID: <296770.c2004966443@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770#issuecomment-2004966443
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the failing locales tests on *-linux platforms.
`glibLocales` was required in nativeCheckInputs for the test to pass.

I still have to investigate why the `python_test` test is failing.
