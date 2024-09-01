From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve Yarn support in Nixpkgs
Date: Sun, 01 Sep 2024 07:12:32 +0000
Message-ID: <317842.c2323204831@nixpkgs.nixlore.dev>
In-Reply-To: <317842@nixpkgs.nixlore.dev>
References: <317842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317842#issuecomment-2323204831
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @pluiedev the Yarn situation has improved quiet a bit since #318015 . We have now https://github.com/NixOS/nixpkgs/issues/324246 that tracks the packages that need to transition to the new `yarn*Hook`s. We also have https://github.com/NixOS/nixpkgs/pull/328544 which is pretty developed that adds `yarnInstallHook`. You are right though that the fact we distribute the too old Yarn v1 is not that good, but we have https://github.com/NixOS/nixpkgs/issues/254369 for that.
