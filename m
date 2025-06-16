From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: me3
Date: Mon, 16 Jun 2025 20:54:15 +0000
Message-ID: <415378.c2978105855@nixpkgs.nixlore.dev>
In-Reply-To: <415378@nixpkgs.nixlore.dev>
References: <415378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415378#issuecomment-2978105855
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package only needs nightly features that are available in the stable compiler, you can use `env.RUSTC_BOOTSTRAP = true;` to trick the stable compiler into thinking that it is building a bootstrapped version of rustc, which does need unstable features. It is a bit of an unsightly hack, but it's common practice in Nixpkgs.
