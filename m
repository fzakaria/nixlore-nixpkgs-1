From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Mon, 03 Jun 2024 08:18:33 +0000
Message-ID: <306730.c2144571390@nixpkgs.nixlore.dev>
In-Reply-To: <306730@nixpkgs.nixlore.dev>
References: <306730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306730#issuecomment-2144571390
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this PR on top of `master`, and both `apptainer` and `singularity` seems working well.

I don't know how to test those GPG-related functionality. @SomeoneSerge @FynnFreyer, could you help test if the GPU works with these changes applied?

BTW, should we rename `pkgs.{apptainer,singularity}-overriden-nixos` to `pkgs.{apptainer,singularity}-overridden-nixos` in this PR? The renaming should not break any workflow we maintain, and we have explicitly stated that the two variant packages are for binary caching only.
