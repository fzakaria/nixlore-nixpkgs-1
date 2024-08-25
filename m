From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 16:26:02 +0000
Message-ID: <337285.c2308914437@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2308914437
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after actually reading the linked issue (sorry!) you should instead replace the shebang with `#!${python3.withPackages (ps: […])}`.
