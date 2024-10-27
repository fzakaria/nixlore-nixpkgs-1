From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: cudaPackages.hasCudaObjects: init
Date: Sun, 27 Oct 2024 20:41:30 +0000
Message-ID: <351679.c2440168081@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679#issuecomment-2440168081
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i opted for `passthru.tests` rather than a `installCheckPhase` hook do avoid a `cudaPackages`-wide dependence on `cuobjdump`
