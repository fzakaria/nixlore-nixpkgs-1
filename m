From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skippy: init at 0.80.13
Date: Sat, 21 Nov 2026 22:06:08 +0000
Message-ID: <581182.c7069940459@nixpkgs.nixlore.dev>
In-Reply-To: <581182@nixpkgs.nixlore.dev>
References: <581182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581182#issuecomment-7069940459
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121220608.shGqEI2BJpjCz-qP6vhw6KR5gBWuyODTXWuzTTR3r8o@z>

@ConnorBaker Could you please review this PR? `skippy` uses the same 0.80.0 release and Nix-built runtime as `mesh-llm`, with the GPU backend from `nixpkgs.config` like `mesh-llm`. #583562 (`skippy-tools`) builds on it, thx so much .. there will be even more :-)
