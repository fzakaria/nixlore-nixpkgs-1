From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.numpy_2: init at 2.0.0
Date: Thu, 16 May 2024 02:31:12 +0000
Message-ID: <310837.c2113900984@nixpkgs.nixlore.dev>
In-Reply-To: <310837@nixpkgs.nixlore.dev>
References: <310837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310837#issuecomment-2113900984
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`numexpr` has already been patched in https://github.com/NixOS/nixpkgs/commit/a00fc32b31cd002d8262fe4b15ddabd3e30580da.

Due to ABI compatibility, the number of packages that require numpy2 as a build-time dependency is increasing, but I have yet to see one that requires numpy2 as a runtime dependency.
