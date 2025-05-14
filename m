From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: recompressed chromium source FOD differs between unstable and release-24.11 because of zstd version mismatch
Date: Wed, 14 May 2025 13:17:17 +0000
Message-ID: <407015.c2880216043@nixpkgs.nixlore.dev>
In-Reply-To: <407015@nixpkgs.nixlore.dev>
References: <407015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407015#issuecomment-2880216043
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known, see <https://github.com/NixOS/nixpkgs/pull/399241#issuecomment-2813095383>.

Depending on the reason why you don't want to use cache.nixos.org, you can build the FOD on unstable and then use the it to build chromium on stable, until I find the time to fix this properly.
