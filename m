From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 12:14:11 +0000
Message-ID: <405934.c2872320292@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2872320292
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @mdaniels5757 and @langsjo for your suggestions. Adding `dependency('icu-uc')` to `src/meson.build` totally fixed the issue.

Additional thanks to @langsjo for the `libflif` nix expression which seems to work just fine as is (I only made some minor modifications).

Also, fwiw Wayland backend seems to be working fine on my setup @mdaniels5757.
