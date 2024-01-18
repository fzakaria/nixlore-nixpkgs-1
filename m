From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.yaspin: fix build, minor cleanup, python311Packages.termcolor: update meta
Date: Thu, 18 Jan 2024 09:41:22 +0000
Message-ID: <281299.rc1457179461@nixpkgs.nixlore.dev>
In-Reply-To: <281299.rc1456141423@nixpkgs.nixlore.dev>
References: <281299@nixpkgs.nixlore.dev> <281299.rc1456141423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281299#discussion_r1457179461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/termcolor/default.nix b/pkgs/development/python-modules/termcolor/default.nix

This really doesn't matter and I think it is just extra work for me which I don't really want to take.

The package has no maintainer and generally we don't have a strong sense of ownership in python packages to begin with.

Also since it is a no-op change and kinda connected to this change, I want to keep it here, to not create unnecessary PRs and reviewer churn.
