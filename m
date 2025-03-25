From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {jronnet,kclvm,kile-wl,kord}: use fetchCargoVendor
Date: Tue, 25 Mar 2025 06:41:47 +0000
Message-ID: <392689.c2750238136@nixpkgs.nixlore.dev>
In-Reply-To: <392689@nixpkgs.nixlore.dev>
References: <392689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392689#issuecomment-2750238136
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's been broken for while (2023.11.-)
https://hydra.nixos.org/build/293193188

I'll see what I can do later today (~10hrs from now)
If you have a machine to test on, consider testing whether adding a newer `apple-sdk_*` or `(darwinMinVersionHook *)` to `buildInputs` helps.
