From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 04 Sep 2024 23:34:21 +0000
Message-ID: <339619.c2330323804@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2330323804
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the fix is to both pin cuda 12.3 and disable lto?

Correct. As usual, not something I set out to do, but discovered because I ran into a build failure and then tried to reproduce on master... and it failed there, too.
