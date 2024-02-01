From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Thu, 01 Feb 2024 12:02:57 +0000
Message-ID: <285264.c1921170478@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-1921170478
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boehm-gc in nixpkgs requires this patch: https://github.com/NixOS/nix/blob/master/dep-patches/boehmgc-traceable_allocator-public.diff
