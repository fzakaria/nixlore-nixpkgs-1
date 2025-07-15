From: "aileot" <aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Tue, 15 Jul 2025 14:40:26 +0000
Message-ID: <422670.c3073903336@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#issuecomment-3073903336
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version check issue is due to the combination of `versionCheckHook` and the `gibo version`. Though it's not a fundamental solution, but reverting to `installCheckPhase` no longer causes the error. We don't have any strong reasons to go deep into the `versionCheckHook` unless two or more other packages also reproduce such errors, do we?
