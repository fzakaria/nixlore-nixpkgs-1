From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitter, fitter: init at 1.8.0
Date: Thu, 27 Aug 2026 08:09:18 +0000
Message-ID: <355869.c5436236239@nixpkgs.nixlore.dev>
In-Reply-To: <355869@nixpkgs.nixlore.dev>
References: <355869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355869#issuecomment-5436236239
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the feature branch onto the tip of `master` and resolve merge conflicts in `pkgs/top-level/python-packages.nix`.

I also updated fitter from 1.7.1 to 1.8.0.
Since 1.8.0, the upstream adopts NumPy v2 (instead of asserting NumPy v1), so we no longer need to disable runtime dependency checks.

In addition, I also applied the following modernisation:
- Use `finalAttrs` instead of `rec` for overridability.
- Set `__structuredAttrs = true`.
