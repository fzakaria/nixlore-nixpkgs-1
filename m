From: "simon-bueler" <simon-bueler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Fri, 25 Oct 2024 21:12:26 +0000
Message-ID: <347222.c2438874169@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2438874169
X-GitHub-Login: simon-bueler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, `nix run github:matthewpi/nixpkgs/zen-browser#zen-browser` results in error:

`error: builder for '/nix/store/8zy41lcvragvh9s7qkpbqci2cw71gark-zen-browser-unwrapped-1.0.1-a.12.drv' failed to produce output path for output 'out' at '/nix/store/8zy41lcvragvh9s7qkpbqci2cw71gark-zen-browser-unwrapped-1.0.1-a.12.drv.chroot/root/nix/store/4lhqyiq8h3inl7dcwjijxwnr7qspgs67-zen-browser-unwrapped-1.0.1-a.12'
error: 1 dependencies of derivation '/nix/store/32diyq9dwhhp85sz01hjph55n8kd447w-zen-browser-1.0.1-a.12.drv' failed to build`

Ran on x86_64
