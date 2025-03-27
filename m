From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Thu, 27 Mar 2025 22:13:53 +0000
Message-ID: <393637.c2759603080@nixpkgs.nixlore.dev>
In-Reply-To: <393637@nixpkgs.nixlore.dev>
References: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637#issuecomment-2759603080
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running into this fairly regularly with my builds. I agree that disabling some health checks would make sense. 

Here is some more discussion from the hypothesis  team that basically agrees with disabling these health checks in CI environments, and I would extrapolate to mean in nix builds too. https://github.com/HypothesisWorks/hypothesis/issues/2195
