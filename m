From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:48:31 +0000
Message-ID: <338223.c2318352453@nixpkgs.nixlore.dev>
In-Reply-To: <338223@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#issuecomment-2318352453
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of `nixos/modules/config/system-path.nix`, it was already correct that `5` was the default. Using a named constant (which is what `lib.meta.defaultPriority` is) doesn't change that.
