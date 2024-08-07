From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 07 Aug 2024 05:29:15 +0000
Message-ID: <286496.rc1706401642@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1704177595@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1704177595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1706401642
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-core/default.nix b/pkgs/by-name/nf/nf-core/default.nix

> No. Just add it to `all-packages.nix`. [`master`/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md?rgh-link-date=2024-08-07T05%3A18%3A36Z#topythonapplication-function-topythonapplication-function)

@natsukium are you saying that adding a line to `all-packages.nix` is preferred over adding a 2 lines file to a file in `pkgs/by-name`? I disagree.
