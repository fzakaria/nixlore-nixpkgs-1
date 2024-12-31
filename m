From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable compiler runtime-test for cmake when cross-compiling to None platform.
Date: Tue, 31 Dec 2024 07:16:33 +0000
Message-ID: <283623.c2566195643@nixpkgs.nixlore.dev>
In-Reply-To: <283623@nixpkgs.nixlore.dev>
References: <283623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283623#issuecomment-2566195643
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the example!

built `pkgsCross.$host.magic-enum` for a few `-none` triples and confirmed that this patch doesn't regress any of them, and fixes the build for a number of them:
- arm-embedded
- armhf-embedded
- avr
- rx-embedded
- wasm32-unknown-none
