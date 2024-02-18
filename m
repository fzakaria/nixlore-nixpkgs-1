From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wagtail: 5.2.2 -> 6.0.1
Date: Sun, 18 Feb 2024 10:06:03 +0000
Message-ID: <283333.c1951066831@nixpkgs.nixlore.dev>
In-Reply-To: <283333@nixpkgs.nixlore.dev>
References: <283333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283333#issuecomment-1951066831
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update depends on the following pending pull requests:

https://github.com/NixOS/nixpkgs/pull/289714
https://github.com/NixOS/nixpkgs/pull/289713
https://github.com/NixOS/nixpkgs/pull/267816

The dependency on `laces` will also have to be added to the Wagtail package.

Also support for Wagtail 6 will be added in wagtail-localize 1.9 ([currently in alpha](https://github.com/wagtail/wagtail-localize/blob/main/CHANGELOG.md#19alpha1---2024-02-20)).
