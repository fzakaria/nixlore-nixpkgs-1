From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:00:23 +0000
Message-ID: <407629.c2886810926@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886810926
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. But these hooks are also really not very discoverable, so I doubt that many packages will use this. We can of course add it incrementally to packages that caused nixos builds to fail, to avoid regressions, that's very valuable already (but still needs a way to point people to this option).
