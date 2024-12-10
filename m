From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Tue, 10 Dec 2024 13:32:43 +0000
Message-ID: <339706.c2531650354@nixpkgs.nixlore.dev>
In-Reply-To: <339706@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#issuecomment-2531650354
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 we want to merge this?

Note that I haven't tested the patch against 6.8.1 yet, though no changes were required.

I was thinking I would wait for staging-next to have more dependencies done before testing it, but just remembered I have an environment for 6.8.1 on top of unstable already. I can retest the patch itself there tomorrow, though I can't test the nix expression.
