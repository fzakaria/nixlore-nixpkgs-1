From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Thu, 15 May 2025 22:07:11 +0000
Message-ID: <406531.c2885158252@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2885158252
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master, changed `archs` back to `arches`, split up the directory structure of `cudaLib` to group functions semantically and make more clear what's being exported.

Also moved `cudaLib`, `cudaFixups` (was `fixups`) to the top level and removed them from the package fixed-point, along with `lib` and `pkgs` (which were both available through `newscope` anyway).
