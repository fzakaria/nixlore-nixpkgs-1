From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pbr: fix python 3.12 compatibility; python312Packages.openstackdocstheme: allow for python 3.12; openstack for python 3.12
Date: Mon, 09 Dec 2024 18:58:16 +0000
Message-ID: <362467.c2529109968@nixpkgs.nixlore.dev>
In-Reply-To: <362467@nixpkgs.nixlore.dev>
References: <362467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362467#issuecomment-2529109968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't make the PR with backporting in mind but I don't think there are breaking changes and except the cleanups this is the minimal required change to fix the packages for python 3.12 unless we want to take incorrect shortcuts.

The general bump of all openstack tools will not be back ported though.
