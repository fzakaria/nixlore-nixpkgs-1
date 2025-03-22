From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpack-install: init at 0.16.10
Date: Sat, 22 Mar 2025 07:11:33 +0000
Message-ID: <381959.c2745105490@nixpkgs.nixlore.dev>
In-Reply-To: <381959@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959#issuecomment-2745105490
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of skipping every test, the package now only skips the tests that require network access. Which, to be fair, is most of them, however I believe that some tests are still better than no tests.
