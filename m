From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pbr: fix python 3.12 compatibility; python312Packages.openstackdocstheme: allow for python 3.12; openstack for python 3.12
Date: Mon, 09 Dec 2024 17:40:57 +0000
Message-ID: <362467.c2528860826@nixpkgs.nixlore.dev>
In-Reply-To: <362467@nixpkgs.nixlore.dev>
References: <362467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362467#issuecomment-2528860826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes done in that PR fix the issue but in the wrong package and there are still some parts in pbr which then would be wrong. I won't accept them for openstackdocstheme in the long run and I really don't want to play the rebase game. Also the other dependency change is not quite correct.
