From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Thu, 12 Nov 2026 18:48:50 +0000
Message-ID: <351782.c6832818319@nixpkgs.nixlore.dev>
In-Reply-To: <351782@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#issuecomment-6832818319
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes: `nix-build -A python3Packages.torch.tests.tester-mps && ./result/bin/tester-mps`
