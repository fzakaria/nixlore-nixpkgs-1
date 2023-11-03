From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: fix build failing due to pyside2 requiring python <3.11
Date: Fri, 03 Nov 2023 18:38:02 +0000
Message-ID: <263547.c1792951060@nixpkgs.nixlore.dev>
In-Reply-To: <263547@nixpkgs.nixlore.dev>
References: <263547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263547#issuecomment-1792951060
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream doesn't intend to add python 3.11 support to pyside2.

They actually added support in 5.15.11 earlier this month according to the release notes and Qt PySide issue tracker

Does this package work with #263599 which relaxes the Python 3.10 requirement on `python3Packages.pyside2`?
