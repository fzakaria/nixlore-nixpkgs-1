From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.6.1 -> 2.7.0
Date: Wed, 23 Apr 2025 17:54:43 +0000
Message-ID: <400523.c2825086664@nixpkgs.nixlore.dev>
In-Reply-To: <400523@nixpkgs.nixlore.dev>
References: <400523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400523#issuecomment-2825086664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so funnily enough, this is already failing on `master`.
I wanted to bisect the segfault, but `nix-build -A python312Packages.pyopencl --check` on `master` gives me the same error.
I guess we can merge then.
