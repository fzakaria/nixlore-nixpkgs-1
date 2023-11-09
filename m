From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Thu, 09 Nov 2023 15:20:17 +0000
Message-ID: <266115.c1804033451@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115#issuecomment-1804033451
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, we definitely do not want to `throw`. But `broken = true` is still an alternative to `optionalAttrs`, what do you think about those?

I think this deserves its own followup, so I made an issue to track it: https://github.com/NixOS/nixpkgs/issues/266475

It's a specific case of how we choose to handle unavailable/unknown comparabilities.
