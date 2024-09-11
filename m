From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 15:29:18 +0000
Message-ID: <341146.c2343997825@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2343997825
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found why tests in neotest fail

https://github.com/NixOS/nixpkgs/blob/e6b04a8777a9ad21f36cbe3934b26ade37a66384/pkgs/development/lua-modules/overrides.nix#L547-L549

Edit: neotest fails on aarch64-linux, not darwin...
