From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: Init at 0.227.0
Date: Wed, 07 Aug 2024 09:07:21 +0000
Message-ID: <332946.rc1706659136@nixpkgs.nixlore.dev>
In-Reply-To: <332946@nixpkgs.nixlore.dev>
References: <332946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332946#discussion_r1706659136
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix

Removing this will break `python3Packages.mlflow` and `dbx`.

https://github.com/NixOS/nixpkgs/blob/cb9a96f23c491c081b38eab96d22fa958043c9fa/pkgs/development/python-modules/mlflow/default.nix#L69

https://github.com/NixOS/nixpkgs/blob/cb9a96f23c491c081b38eab96d22fa958043c9fa/pkgs/applications/misc/dbx/default.nix#L41
