From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Wed, 24 Sep 2025 11:52:00 +0000
Message-ID: <410730.c3328038337@nixpkgs.nixlore.dev>
In-Reply-To: <410730@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#issuecomment-3328038337
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will note that:

(this didn't catch my eye before) nvme-rs is developed by the PR author himself, which isn't necessarily a bad thing, but the amount of people that use this package is concerning. https://github.com/liberodark/nvme-rs

Nixpkgs should not try to incorporate all packages in existence, as that only leads to maintenance hell.

Also please see [Nixpkgs guide to adding a package](https://github.com/NixOS/nixpkgs/tree/c65a2a6cd2b3c99440c64e58346c19b16eaa0c5b/pkgs#quick-start-to-adding-a-package) and the section "How realistic is it that it will be used by other people?"

CC @Sigmanificient who merged the PR (https://github.com/NixOS/nixpkgs/pull/410530) for adding the package.
