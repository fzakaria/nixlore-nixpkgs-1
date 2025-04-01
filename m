From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mealie: 2.7.1 -> 2.8.0; python3Packages.ingredient-parser-nlp: init at 2.0.0
Date: Tue, 01 Apr 2025 07:55:58 +0000
Message-ID: <392158.c2768505567@nixpkgs.nixlore.dev>
In-Reply-To: <392158@nixpkgs.nixlore.dev>
References: <392158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392158#issuecomment-2768505567
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test fails on aarch64-linux for ofborg with:

> server # [  564.833514] init_db[944]: /nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/bin/python3.12: can't open file '/nix/store/31k1nmm20ah5l2nmh9f6ars0x48fpsz9-mealie-2.8.0/lib/python3.12/site-packages/mealie/scripts/install_model.py': [Errno 2] No such file or directory
