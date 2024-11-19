From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oggvideotools: fix compilation with clang
Date: Tue, 19 Nov 2024 11:16:01 +0000
Message-ID: <357139.c2485429747@nixpkgs.nixlore.dev>
In-Reply-To: <357139@nixpkgs.nixlore.dev>
References: <357139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357139#issuecomment-2485429747
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, [Debian](https://salsa.debian.org/multimedia-team/oggvideotools/-/tree/master/debian/patches?ref_type=heads) and [Fedora](https://src.fedoraproject.org/rpms/oggvideotools/tree/rawhide) ship far more patches, including to fix years‐old CVEs. We probably need to either comb through their patches and add all the ones that are security‐relevant, or mark this as `knownVulnerabilities` and remove it from the `diffoscope` closure. I don’t think we should ship it in 24.11 in its current state.
