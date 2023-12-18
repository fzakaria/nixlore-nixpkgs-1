From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: 5.1.3 -> 5.2.2
Date: Mon, 18 Dec 2023 20:00:36 +0000
Message-ID: <273359.c1861491138@nixpkgs.nixlore.dev>
In-Reply-To: <273359@nixpkgs.nixlore.dev>
References: <273359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273359#issuecomment-1861491138
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue is on hydra: https://hydra.nixos.org/build/243672281

Result of `nixpkgs-review pr 273359` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.wagtail-localize
- python310Packages.wagtail-localize.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist

  16 packages built:

- python310Packages.django-modelcluster
- python310Packages.django-modelcluster.dist
- python310Packages.permissionedforms
- python310Packages.permissionedforms.dist
- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-factories.dist
- python310Packages.wagtail.dist
- python311Packages.django-modelcluster
- python311Packages.django-modelcluster.dist
- python311Packages.permissionedforms
- python311Packages.permissionedforms.dist
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail.dist

LGTM
