From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: fix build
Date: Mon, 15 Jan 2024 15:32:18 +0000
Message-ID: <281093.rc1452517033@nixpkgs.nixlore.dev>
In-Reply-To: <281093.rc1452499422@nixpkgs.nixlore.dev>
References: <281093@nixpkgs.nixlore.dev> <281093.rc1452499422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281093#discussion_r1452517033
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch b/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch

No I mean, I think our hook might be broken and we may want to notify the the hook's maintainers
