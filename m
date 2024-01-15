From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: fix build
Date: Mon, 15 Jan 2024 15:33:17 +0000
Message-ID: <281093.rc1452518114@nixpkgs.nixlore.dev>
In-Reply-To: <281093.rc1452499422@nixpkgs.nixlore.dev>
References: <281093@nixpkgs.nixlore.dev> <281093.rc1452499422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281093#discussion_r1452518114
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch b/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch

Well, "broken" in the sense that it expects python packages to be valid and unconditionally drops dead if they're not
