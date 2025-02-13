From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Thu, 13 Feb 2025 14:14:11 +0000
Message-ID: <381227.c2656724473@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#issuecomment-2656724473
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should make `nix run` works:

https://github.com/NixOS/nixpkgs/blob/9cbd33cc574480d4e8664c3586dbb8322d6cdb87/pkgs/by-name/mo/moonlight-qt/package.nix#L79
