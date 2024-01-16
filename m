From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: __structuredAttrs works with autoPatchelf since #272752
Date: Tue, 16 Jan 2024 20:36:01 +0000
Message-ID: <281376.rc1453999400@nixpkgs.nixlore.dev>
In-Reply-To: <281376.patch.c86b13ed6db7@nixpkgs.nixlore.dev>
References: <281376@nixpkgs.nixlore.dev> <281376.patch.c86b13ed6db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281376#discussion_r1453999400
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix

RE: nixpkgs-review

So how long does the full package set rebuild take nowadays? We could merge into `cuda-updates` and then inspect the hercules dashboard. The cuda12 stuff is already there
