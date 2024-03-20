From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Wed, 20 Mar 2024 17:26:57 +0000
Message-ID: <297392.c2010166312@nixpkgs.nixlore.dev>
In-Reply-To: <297392@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#issuecomment-2010166312
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not completely sure what you mean. The change for foreman? Or did something else change that I missed?

The package itself is now in a [separate file](https://github.com/NixOS/hydra/blob/master/package.nix), and some of the dependencies were cleaned up.
