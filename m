From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Thu, 23 Nov 2023 04:23:24 +0000
Message-ID: <269345.c1823805807@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1823805807
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-p chromium` for a quick test. Builds, runs, plays youtube without issue. Anything specific that needs runtime prodding?

Result of `nixpkgs-review pr 269345` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- chromium
- chromium.sandbox (chromium.sandbox.sandbox)
