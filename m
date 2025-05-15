From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 18:41:18 +0000
Message-ID: <405980.c2884752553@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2884752553
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda this will fail to build on Darwin unless the sandbox is disabled (as Hydra does). I was asked to remove the disabled test list that would let this build in the sandbox, see https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2869773774 above
