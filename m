From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Fri, 07 Feb 2025 20:07:55 +0000
Message-ID: <378400.c2644027039@nixpkgs.nixlore.dev>
In-Reply-To: <378400@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#issuecomment-2644027039
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, someone else [added](https://github.com/NixOS/nixpkgs/blob/182fd63145b3b172dc93ef406195d526959a1fa2/pkgs/development/python-modules/mcp/default.nix#L23)  `mcp`, so I removed it from here and rebased on latest master. I also upgraded to the latest `0.8.3`.

I also went ahead and closed the conversations that were either addressed or have become irrelevant.

It failed to build at first but after a new rebase on master I got it working again.
