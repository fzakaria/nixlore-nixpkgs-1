From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.analytics-python: init at 1.4.0
Date: Sun, 19 Nov 2023 15:14:00 +0000
Message-ID: <267949.rc1398418766@nixpkgs.nixlore.dev>
In-Reply-To: <267949.patch.326162798804@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev> <267949.patch.326162798804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949#discussion_r1398418766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix

The directory name must reflect the package name.

https://github.com/segmentio/analytics-python/blob/master/setup.py#L35
