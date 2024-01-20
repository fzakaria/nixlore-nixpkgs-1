From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: relax django-taggit dependency
Date: Sat, 20 Jan 2024 03:09:51 +0000
Message-ID: <275356.c1901702165@nixpkgs.nixlore.dev>
In-Reply-To: <275356@nixpkgs.nixlore.dev>
References: <275356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275356#issuecomment-1901702165
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `python311Packages` instead of `python3Packages` in the commit message to avoid calling the ofborg build manually.

> Commit names of Python libraries should reflect that they are Python libraries, so write for example python311Packages.numpy: 1.11 -> 1.12. It is highly recommended to specify the current default version to enable automatic build by ofborg.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
