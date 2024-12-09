From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cubyz
Date: Mon, 09 Dec 2024 22:25:12 +0000
Message-ID: <363653.c2529665443@nixpkgs.nixlore.dev>
In-Reply-To: <363653@nixpkgs.nixlore.dev>
References: <363653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363653#issuecomment-2529665443
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This relies on Zig Nightly](https://github.com/PixelGuys/Cubyz/blob/0f754c44a001958c26c0f32017e8a0a166e57620/.zig-version) and not stable Zig, which prevents it from being packaged in Nixpkgs. You could write a flake for it with something like https://github.com/mitchellh/zig-overlay though
