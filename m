From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Mon, 03 Feb 2025 11:15:47 +0000
Message-ID: <377954.c2630653700@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#issuecomment-2630653700
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway. Normally we have the strict policy of reducing warnings/errors to zero in our hydra evaluations.

I think this kind of warning will break that goal. (If it doesn’t we have a different problem because that means that some of the warning you recently introduced will not appear to us on hydra.)

I am not sure which way forward we go. I think the warning is a good idea in principle.

Wait do we even have an active ghcjs cross job for reflex-dom? Maybe we keep it disabled until the warning is fixed?
