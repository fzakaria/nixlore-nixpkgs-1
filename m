From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Wed, 09 Oct 2024 04:32:41 +0000
Message-ID: <347354.r2355995900@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#pullrequestreview-2355995900
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't add an application to `python-modules`. If you want to add a plugin system, take a look at `poetry` and `nbqa`.

We also recommend that you read the [python packaging guide](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines) carefully and submit several small PRs, rather than putting a lot of changes into a single PR. This makes it easier for us to review and fix.
Thanks.
