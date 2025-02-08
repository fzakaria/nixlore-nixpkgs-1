From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] z3_4_12: 4.12.5 -> 4.12.6; z3_4_13: init at 4.13.4; fix Z3 builds
Date: Sat, 08 Feb 2025 20:47:22 +0000
Message-ID: <374875.c2645935827@nixpkgs.nixlore.dev>
In-Reply-To: <374875@nixpkgs.nixlore.dev>
References: <374875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374875#issuecomment-2645935827
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding a separate commit to reverse the default version change, could you amend this to the commit that did the bump? This will give a clean history, and no matter which commit you'll end up checking out in the future - there will be no temporary version bump here.

This will cause the cherry-pick job to fail, but that's fine - the CI output of that job will let us know exactly how you deviated from the cherry-pick to confirm.
