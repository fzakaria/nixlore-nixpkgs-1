From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Tue, 18 Aug 2026 19:43:54 +0000
Message-ID: <324124.c5333195050@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-5333195050
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is surpassed by PR #469804, closing.

PR #469804 tells `makeOverridablePythonAttrs` (i.e., `<pkg>.overridePythonAttrs`) to handle both `checkPhase` and `installCheckPhase`, while passing only `installCheckPhase` to `stdenv.mkDerivation`.
Such approach is much more flexible and backward-compatible while ensuring the attribute correctness of `finalAttrs`.

I'll move the documentation change from this PR to PR #469804 or subsequent PRs.

- #469804

@SandaruKasa
