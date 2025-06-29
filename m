From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Sun, 29 Jun 2025 21:33:23 +0000
Message-ID: <402163.c3017147963@nixpkgs.nixlore.dev>
In-Reply-To: <402163@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#issuecomment-3017147963
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank it seems that wgpu-py [expects](https://github.com/pygfx/wgpu-py/blob/d25edb102644f74c0d12e24996f757eac77b57fa/wgpu/backends/wgpu_native/__init__.py#L14) `v24.0.3.1`, but nixpkgs packages `v25.0.2.1`, so I guess this can't be merged until wgpu-py releases a suitable version.
