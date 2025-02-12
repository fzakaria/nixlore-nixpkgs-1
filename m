From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 12 Feb 2025 16:33:56 +0000
Message-ID: <360151.c2654255855@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2654255855
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you know how to make a matrix test here in nixpkgs repo?
> 
> Yes, you can `@ofborg build a b c` where a b c different attribute names in `pkgs`.

@RossComputerGuy, it [skipped](https://github.com/NixOS/nixpkgs/pull/360151/checks?check_run_id=37107951975)! What am I missing?


```
OfBorg / androidenv.test-suite.tests on aarch64-darwin

No attempt

The following builds were skipped because they don't evaluate on aarch64-darwin: androidenv.test-suite.tests
Details
Partial log

Cannot nix-instantiate `androidenv.test-suite.tests` because:
error: access to absolute path '/private' is forbidden in restricted mode

```
