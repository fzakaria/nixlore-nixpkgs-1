From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 19:54:08 +0000
Message-ID: <420566.r2984468168@nixpkgs.nixlore.dev>
In-Reply-To: <420566@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#pullrequestreview-2984468168
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You did not add any passthru tests, so the "Tested, as applicable: " checkbox does *not* apply. The `checkPhase` tests are part of the "build".

You checked all the release notes related checkboxes - but should not do so. You didn't write any of that (and don't need to).
