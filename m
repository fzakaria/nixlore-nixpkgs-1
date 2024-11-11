From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 22:22:28 +0000
Message-ID: <355284.c2469187250@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469187250
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately whatever we do is going to have to land within the first few weeks post‐release, unless we decide to significantly delay the release for this, which seems unlikely when the main issue is on unsupported platforms and supported hardware that may be susceptible to the issue is very rare. `systemd` changes have to go through `staging` and the current `staging-next` cycle is already a few days late relative to the release schedule, so our only option to address this is throwing a revert of the patch into `staging` and waiting for the first post‐24.11 cycle to run.
