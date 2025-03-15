From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sat, 15 Mar 2025 23:54:30 +0000
Message-ID: <389036.c2727064695@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727064695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed my `aarch64-darwin` nixpkgs-review run has failed due to unexpected errors, and hence produced a partly false negative report. From the list of aarch64-darwin failures listed above in @qbisi's comment, `hydra-check` says:

 - python312Packages.inequality succeeds on hydra: true
 - python312Packages.mapclassify succeeds on hydra: true
 - python312Packages.momepy succeeds on hydra: true
 - python313Packages.inequality succeeds on hydra: true
 - python313Packages.mapclassify succeeds on hydra: true
 - python313Packages.momepy succeeds on hydra: true

The build log of these would be interesting to inspect. I'm currently running another `nixpkgs-review` on the Nix's community's `aarch64-darwin` builder, in order to get the logs my self, and be able to debug it by having all of the other builds in the cache.
