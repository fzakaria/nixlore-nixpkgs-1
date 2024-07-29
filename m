From: "slice" <slice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.curl-cffi on `aarch64-darwin`
Date: Mon, 29 Jul 2024 19:47:20 +0000
Message-ID: <320196.c2256768884@nixpkgs.nixlore.dev>
In-Reply-To: <320196@nixpkgs.nixlore.dev>
References: <320196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320196#issuecomment-2256768884
X-GitHub-Login: slice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the error still happen after rebasing on current master?

Oh, it's fixed on current master, yeah—if I pin the nixpkgs input in my flake to c7b5f486d39f75b7653fb3246297e58ceef3e8fb (committed 5 minutes ago as of writing) then I'm able to build my user environment again. So this seems fixed by that.
