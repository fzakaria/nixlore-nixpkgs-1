From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Thu, 01 Aug 2024 09:34:04 +0000
Message-ID: <331173.c2262592633@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#issuecomment-2262592633
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please rename the PR to: python3Packages.grep-ast: init at 0.3.3

This is not necessary. Instead, we recommend `python312Packages`.
Also, this PR should consist of the following two commits.
- python312Packages.grep-ast at 0.3.3
- python312Packages.tree-sitter0_21: remove Python 3.12 limit

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

> Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. It is highly recommended to specify the current default version to enable automatic build by ofborg. Note that pythonPackages is an alias for python27Packages.
