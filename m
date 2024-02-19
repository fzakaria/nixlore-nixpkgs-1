From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.4 -> 1.1.10
Date: Mon, 19 Feb 2024 11:55:27 +0000
Message-ID: <289256.rc1494437648@nixpkgs.nixlore.dev>
In-Reply-To: <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
References: <289256@nixpkgs.nixlore.dev> <289256.patch.631add00abcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289256#discussion_r1494437648
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -26,6 +28,6 @@ buildPythonPackage rec {
>      description = "MariaDB Connector/Python";
>      homepage = "https://github.com/mariadb-corporation/mariadb-connector-python";
>      license = licenses.lgpl21Only;

The license seems to be lgpl21Plus.
https://github.com/mariadb-corporation/mariadb-connector-python/tree/v1.1.10?tab=readme-ov-file#license
