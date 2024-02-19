From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] mlflow: 2.7.0 -> 2.12.1
Date: Mon, 19 Feb 2024 20:29:43 +0000
Message-ID: <289835.r1889128443@nixpkgs.nixlore.dev>
In-Reply-To: <289835@nixpkgs.nixlore.dev>
References: <289835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289835#pullrequestreview-1889128443
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes looks pretty big for 23.11, it might be preferable to backport the fix directly. https://github.com/mlflow/mlflow/commit/432b8ccf27fd3a76df4ba79bb1bec62118a85625 applies cleanly on top of the 2.7.0.


The commit message should start with `python3Packages.mlflow` to trigger OfBorg.
