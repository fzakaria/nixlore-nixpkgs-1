From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Mon, 22 Jan 2024 23:58:00 +0000
Message-ID: <282184.c1905046415@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1905046415
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Well I guess we have a (rough) commit window now to bisect on.

Btw, I'm curious: does `python3Packages.jaxlib-bin` work any better for you on master? We don't have a CUDA alias for that one, so you'll need to set `config.cudaSupport = true`
