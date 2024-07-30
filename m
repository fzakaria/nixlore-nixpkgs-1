From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.av: 11.0.0 -> 12.3.0, refactor, adopt
Date: Tue, 30 Jul 2024 14:24:07 +0000
Message-ID: <317556.rc1697064325@nixpkgs.nixlore.dev>
In-Reply-To: <317556.patch.38c5c5044d08@nixpkgs.nixlore.dev>
References: <317556@nixpkgs.nixlore.dev> <317556.patch.38c5c5044d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317556#discussion_r1697064325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/allow-skipping-network-tests.patch b/pkgs/development/python-modules/av/allow-skipping-network-tests.patch

Let's use a [marker](https://docs.pytest.org/en/6.2.x/mark.html) called "network" instead. You can then use `pytestFlagsArray = [ "-m 'not network'" ]`.
And can you try to get this merged upstream?
