From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiotarfile: use fetchCargoVendor and refactor
Date: Sun, 09 Mar 2025 22:38:28 +0000
Message-ID: <386744.c2709108743@nixpkgs.nixlore.dev>
In-Reply-To: <386744@nixpkgs.nixlore.dev>
References: <386744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386744#issuecomment-2709108743
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.12 package failed with `/nix/store/y6lsn8yii574chgn4jjmrm38ncbr9p0m-unittest-check-hook/nix-support/setup-hook: line 6:  2264 Segmentation fault      (core dumped) /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 -m unittest discover "${flagsArray[@]}"`.

Built successfully when trying again ...
