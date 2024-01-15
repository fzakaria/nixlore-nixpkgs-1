From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchmetrics: fix build
Date: Mon, 15 Jan 2024 15:16:27 +0000
Message-ID: <281093.rc1452499422@nixpkgs.nixlore.dev>
In-Reply-To: <281093.patch.1b7107b4b3f8@nixpkgs.nixlore.dev>
References: <281093@nixpkgs.nixlore.dev> <281093.patch.1b7107b4b3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281093#discussion_r1452499422
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch b/pkgs/development/python-modules/torchmetrics/0001-remove-illegal-name-from-extra-dependencies.patch

This looks like a potential error handling issue in the hook, maybe worth reporting in a separate issue in Nixpkgs?
