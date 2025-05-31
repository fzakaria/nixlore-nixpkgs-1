From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sat, 31 May 2025 10:46:22 +0000
Message-ID: <402019.c2924926592@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2924926592
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What needs to improve/minimize is the `pkgs/by-name/de/depthai-core/0001-nixos-specific-patches.patch`. The patched out lines are mostly due to VCPKG that has CMake configs for the dependencies but they are not present in Nix so needs revert to `pkg-config`.
