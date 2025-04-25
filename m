From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.3.1 -> 2025.1
Date: Fri, 25 Apr 2025 15:46:45 +0000
Message-ID: <399364.c2830784730@nixpkgs.nixlore.dev>
In-Reply-To: <399364@nixpkgs.nixlore.dev>
References: <399364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399364#issuecomment-2830784730
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PyCharm doesn't have separate pro and community versions anymore https://www.jetbrains.com/pycharm/whatsnew/

So, should the two packages be consolidated into a single `jetbrains.pycharm` package?

Currently, it's [a bit of a mess](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=pycharm):

- [jetbrains.pycharm-community](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm-community&from=0&size=50&sort=relevance&type=packages&query=pycharm) and [jetbrains.pycharm-community-src](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm-community-src&from=0&size=50&sort=relevance&type=packages&query=pycharm) are both still version 2024.3.1.1 (without uv support)
- [jetbrains.pycharm-community-bin](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm-community-bin&from=0&size=50&sort=relevance&type=packages&query=pycharm) and [jetbrains.pycharm-professional](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm-professional&from=0&size=50&sort=relevance&type=packages&query=pycharm) are both version 2025.1 (with hatch + uv support)

The first two would need to be deprecated / deleted, the latter two would need to be consolidated into one.
