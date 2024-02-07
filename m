From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] python311Packages.django_3: 3.2.23 -> 3.2.24; python311Packages.django_5: 5.0.1 -> 5.0.2
Date: Wed, 07 Feb 2024 01:13:26 +0000
Message-ID: <286852.c1931069673@nixpkgs.nixlore.dev>
In-Reply-To: <286852@nixpkgs.nixlore.dev>
References: <286852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286852#issuecomment-1931069673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286852` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- baserow
- baserow.dist

  11 packages built:

- etebase-server (python311Packages.etebase-server)
- python310Packages.django_3
- python310Packages.django_3.dist
- python310Packages.django_5
- python310Packages.django_5.dist
- python310Packages.etebase-server
- python311Packages.django_3
- python311Packages.django_3.dist
- python311Packages.django_5
- python311Packages.django_5.dist
- seahub
