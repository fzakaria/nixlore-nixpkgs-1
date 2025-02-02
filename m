From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: 1.21.2 -> 1.22.0
Date: Sun, 02 Feb 2025 18:17:51 +0000
Message-ID: <378613.c2629500583@nixpkgs.nixlore.dev>
In-Reply-To: <378613@nixpkgs.nixlore.dev>
References: <378613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378613#issuecomment-2629500583
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extraneous arguments should be removed from `pkgs/top-level/all-packages.nix` too, evaluation is failing.
