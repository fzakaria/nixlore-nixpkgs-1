From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.einops: (check) notebook.py test failed from timeout
Date: Wed, 27 Aug 2025 04:10:53 +0000
Message-ID: <418240.c3226674889@nixpkgs.nixlore.dev>
In-Reply-To: <418240@nixpkgs.nixlore.dev>
References: <418240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418240#issuecomment-3226674889
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro steps: overload your system, the test phase acts as a ~~DPS check~~ performance test.

Potential workaround: passing -j1 to whatever you were trying to build that hit the einops failure may allow it to succeed by leaving more CPU for the test to pass before it times out
