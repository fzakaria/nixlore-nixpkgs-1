From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/movim: fix minification options & document them
Date: Tue, 11 Mar 2025 04:15:13 +0000
Message-ID: <388600.c2712559905@nixpkgs.nixlore.dev>
In-Reply-To: <388600@nixpkgs.nixlore.dev>
References: <388600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388600#issuecomment-2712559905
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should use [mkRemovedOptionModule](https://github.com/hsjobeki/nixpkgs/blob/migrate-doc-comments/lib/modules.nix#L1290:C27) when removing options.
