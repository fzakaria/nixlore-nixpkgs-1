From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 17 Jun 2024 19:10:20 +0000
Message-ID: <313497.rc1643321975@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1643321975
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix

Since this is new code, mind formatting it with `nixfmt-rfc-style`? Really increases the readability, I find.
