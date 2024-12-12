From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: builder.pl: use signature and move the `ignoreSingleFileOutputs` parameter after the collision-related ones
Date: Thu, 12 Dec 2024 10:16:59 +0000
Message-ID: <364203.c2538461477@nixpkgs.nixlore.dev>
In-Reply-To: <364203@nixpkgs.nixlore.dev>
References: <364203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364203#issuecomment-2538461477
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stigtsp Since `use v5.40` requires extra fixes, let's do it in a separate PR instead. I'll drop the commit from this PR.

If it doesn't work with the feature flags from 5.40, then it's fine to not include that change of course. :+1:
