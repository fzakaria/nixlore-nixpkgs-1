From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: no easy/convenient way to build from a fork or untagged commit
Date: Sat, 14 Jun 2025 19:01:53 +0000
Message-ID: <415969.c2973014574@nixpkgs.nixlore.dev>
In-Reply-To: <415969@nixpkgs.nixlore.dev>
References: <415969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415969#issuecomment-2973014574
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked so much at the builder.nix and still missed it.

Yeah it's not obvious and also not very convenient. For me it was always enough to use `overrideBundleAttrs` but it can get messy depending on what you want to do.

> If you agree then I'll open a small PR to document this

That would be great, very much appreciated.
