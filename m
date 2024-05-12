From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds CUDA automatic update script and support for CUDA 12.4.1
Date: Sun, 12 May 2024 18:40:29 +0000
Message-ID: <308667.c2106340152@nixpkgs.nixlore.dev>
In-Reply-To: <308667@nixpkgs.nixlore.dev>
References: <308667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308667#issuecomment-2106340152
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work on this! That said, I’m hesitant to do much with this ahead of #306172. In addition to fixed output derivations, faster eval, and a host of other fixes and re-organizations, it includes new manifests.

The reason I hadn’t checked in new manifests was because of the change of format NVIDIA made —- the script I wrote which parses all of them hasn’t been updated yet. That work is taking place in https://github.com/ConnorBaker/cuda-redist-find-features/pull/13, which #306172 is based on.

I apologize for the delay in getting new manifests up! It should be done sometime soon (TM).
