From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:46:10 +0000
Message-ID: <338223.c2318346111@nixpkgs.nixlore.dev>
In-Reply-To: <338223@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#issuecomment-2318346111
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good idea but also scares me – some of these expressions were presumably crafted to let certain packages win and presumably it’s not unlikely that this will change that? Mostly I worry about `nixos/modules/config/system-path.nix`, but maybe there’s a NixOS test that exercises it or we could add one?
