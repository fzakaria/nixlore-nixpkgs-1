From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Fri, 26 Jul 2024 19:53:22 +0000
Message-ID: <324665.c2253373573@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2253373573
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Should we specify run-time LOCALE_ARCHIVE with wrapProgram? I'm unfamiliar with LOCALE, but the test failure without it indicates that `argc build` would only emit Unicode strings correctly if `LOCALE_ARCHIVE` is present.
