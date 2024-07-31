From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 19:09:29 +0000
Message-ID: <330747.c2261227850@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261227850
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like such a test exists:
https://github.com/NixOS/nixpkgs/blob/928c7787d120d237b0b31b709bd626ead4a60d34/pkgs/development/python-modules/mlflow/default.nix#L104

So then I agree that the test exists and passes, but at the same time it fails for me, on a clean build (I even ran the above with `--pure`), and on multiple machines. Something strange is going on for sure...
