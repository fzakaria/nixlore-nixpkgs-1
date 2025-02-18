From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 16:18:46 +0000
Message-ID: <371541.c2666198259@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#issuecomment-2666198259
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [contributing guidelines for python packaging](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines):

> Packages from sources such as GitHub and GitLab that do not exist on PyPI should not use a name that is already used on PyPI. When possible, they should use the package repository name prefixed with the owner (e.g. organization) name and using a - as delimiter.

My reading is that it is not _necessary_ for a package to be on PyPI to be included in `python3Packages`. Historically, I recall us having both `django_4` and `django_5` packaged in the package set, as an example.

EDIT: I'd probably recommend calling the package `beancount_3`.
