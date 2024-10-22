From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Tue, 22 Oct 2024 06:54:58 +0000
Message-ID: <345954.c2428405204@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2428405204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to fix `isa-l` for `aarch64-darwin` in #350167 by fetching upstream patches.
> 
> If it doesn't work, how about disabling XrdEc with the CMake flag `(lib.cmakeBool "ENABLE_XRDEC" false)` on `aarch64-darwin`?

Ok, this looks fine, keep me updated.
