From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Sun, 28 Apr 2024 13:20:02 +0000
Message-ID: <305920.c2081483300@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2081483300
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that sounds like a tough problem that's easy to miss with so many moving parts.

@GZGavinZhao  Have you thought about if/how you want to move forward?

I'm planning to open a PR with my earlier approach, so that we have a backup plan ready, in case there is a consensus around wanting to have `composable_kernel` cached somehow in time for the 24.04 release, but there is no better solution that's ready to merge.
