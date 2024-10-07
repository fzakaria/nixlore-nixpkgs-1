From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.sphinx-mdinclude: fix build, 0.6.1 -> 0.6.2
Date: Mon, 07 Oct 2024 13:54:18 +0000
Message-ID: <347002.c2397003551@nixpkgs.nixlore.dev>
In-Reply-To: <347002@nixpkgs.nixlore.dev>
References: <347002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347002#issuecomment-2397003551
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you change your commit messages and a PR title from `sphinx-mdinclude` to `python312Packages.sphinx-mdinclude` since this is a python library?

> Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. It is highly recommended to specify the current default version to enable automatic build by ofborg. Note that pythonPackages is an alias for python27Packages.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
