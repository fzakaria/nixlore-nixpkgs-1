From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: frigate: How to download openvino model?
Date: Mon, 08 Sep 2025 12:23:07 +0000
Message-ID: <401399.c3266045997@nixpkgs.nixlore.dev>
In-Reply-To: <401399@nixpkgs.nixlore.dev>
References: <401399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401399#issuecomment-3266045997
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that the `coco_91cl_bkgr.txt` file is already part of the frigate package at `"${pkgs.frigate}/share/frigate/coco_91cl_bkgr.txt"`.

And I also saw that inclusion of the OpenVINO model "ssdlite-mobilenet-v2" was actually intended: https://github.com/NixOS/nixpkgs/blob/9c7052e59499e7b31e9b3565fbcd15ceaee10c69/pkgs/by-name/fr/frigate/package.nix#L62
