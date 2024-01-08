From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda-library-samples: Only enable on Linux, fix channel
Date: Mon, 08 Jan 2024 22:33:25 +0000
Message-ID: <279684.c1881926560@nixpkgs.nixlore.dev>
In-Reply-To: <279684@nixpkgs.nixlore.dev>
References: <279684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279684#issuecomment-1881926560
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And only adding packages to a package set if they are supported on the platform is also very much not conventional. meta.platforms should be used instead..

Tracking in https://github.com/NixOS/nixpkgs/issues/266475 (even if the title doesn't suggest)

> pkgs/test/cuda/*/extension.nix are being used to extend the cudaPackages 

Opened https://github.com/NixOS/nixpkgs/issues/279703. Not even sure how long they've been in `test/`
