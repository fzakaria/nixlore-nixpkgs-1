From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Thu, 28 Dec 2023 16:37:20 +0000
Message-ID: <274479.c1871328869@nixpkgs.nixlore.dev>
In-Reply-To: <274479@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#issuecomment-1871328869
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not convinced `all` is a good idea

This PR does not change our derivation to use `"all"`, it allows one to use `["all"]` when overriding, without needing to do something as weird as `["all" "zink" "d3d12"]`, the other option would be just to document this uncommon solution.
