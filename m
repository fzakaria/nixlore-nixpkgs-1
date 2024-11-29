From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Fri, 29 Nov 2024 16:01:32 +0000
Message-ID: <359602.c2508081066@nixpkgs.nixlore.dev>
In-Reply-To: <359602@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#issuecomment-2508081066
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be great if we could add a sanity check to passthru.tests that tries to run each of these programs. Do you think that's feasible? I know there are a lot and not all of them are easy to test.

I honestly think it's unnecessary. Not only are there a few dependencies to begin with, but it's unclear if we should put much effort into scripts that might not be used. In the future, we can see which scripts need more attention (if any) and write tests for when their deps change.
