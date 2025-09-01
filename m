From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels: fix build by applying custom fix
Date: Mon, 01 Sep 2025 20:00:22 +0000
Message-ID: <410804.c3243181082@nixpkgs.nixlore.dev>
In-Reply-To: <410804@nixpkgs.nixlore.dev>
References: <410804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410804#issuecomment-3243181082
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is unmaintained, the 3.4.1 version is from 2018: https://github.com/j-evins/glabels-gtk/releases/tag/glabels-3_4_1, with no commits since (some translation updates in 2018, but no actual code change). The issue tracker has been removed, and the homepage now redirects to `glabels-qt` which we also have packaged in nix. I don't think it is super viable to get this patch upstreamed at this point.

Seeing as there is no upstream support for `glabel-gtk` anymore and its broken in nixpkgs, i was actually considering dropping that package outright and suggesting `glabel-qt` to users instead.
