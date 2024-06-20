From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Thu, 20 Jun 2024 00:23:28 +0000
Message-ID: <313497.rc1646779714@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1643321975@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1643321975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1646779714
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix

Hm, I find to me it's a mix of improving or worsening readability... e.g. not sure about what it does with `flatMapSlices` or the call to it in `readOption`, and some of rewrapping `if then else` to one line is a bit harder to read than having it split up in my opinion...

I could see if I can rephrase those bits in a way that the `nixfmt-rfc-style`-reformatted ends up more sensical too, if you think that would be valuable
