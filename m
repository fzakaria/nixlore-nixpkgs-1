From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Mon, 17 Feb 2025 19:12:07 +0000
Message-ID: <382630.c2663913862@nixpkgs.nixlore.dev>
In-Reply-To: <382630@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#issuecomment-2663913862
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time writing a nixpkgs nixosTest, this stuff is pretty cool.

Alright, so now we've got two smoke tests.

1. Platform native encrypt test, should run anywhere regardless of tpm
2. nixos vm test with `virtualisation.tpm.enable`, actually tests the full decryption path
