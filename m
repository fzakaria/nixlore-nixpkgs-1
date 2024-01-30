From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Tue, 30 Jan 2024 08:27:16 +0000
Message-ID: <270691.c1916308913@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1916308913
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it might be useful, I tried enabling `vulkanSupport` on darwin-aarch64, and it builds fine on top of #284256 with if you also add a dependency on `VideoToolbox`, but the app bundling needs additional modifications. The python script tries to sign by itself now, but `sigtool` doesn't have `--deep`.
