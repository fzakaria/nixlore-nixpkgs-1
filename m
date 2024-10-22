From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cgal: init at 5.6.1.post202403291426
Date: Tue, 22 Oct 2024 15:29:58 +0000
Message-ID: <344966.c2429602630@nixpkgs.nixlore.dev>
In-Reply-To: <344966@nixpkgs.nixlore.dev>
References: <344966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344966#issuecomment-2429602630
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up: this broke python3Packages.ifcopenshell. I think this is because adding a python package with the same name as a native package change what is passed to other python packages (ifcopenshell depends on the native gdal).

I don't know how to fix that because ifcopenshell is not declared in `all-packages.nix`. Any idea @natsukium @7c6f434c?
