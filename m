From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.11] python312Packages.django_4: 4.2.19 -> 4.2.21
Date: Wed, 07 May 2025 23:07:19 +0000
Message-ID: <405083.c2860652293@nixpkgs.nixlore.dev>
In-Reply-To: <405083@nixpkgs.nixlore.dev>
References: <405083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405083#issuecomment-2860652293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that they bumped the setuptools constraint up in 4.2.21, so this needs further work.

https://github.com/django/django/commit/3456eee4a3a00dc14e72d4f7d6eecc15ed9571e7
