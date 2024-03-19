From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove licenses.agpl3
Date: Tue, 19 Mar 2024 13:58:31 +0000
Message-ID: <297173.c2007254841@nixpkgs.nixlore.dev>
In-Reply-To: <297173@nixpkgs.nixlore.dev>
References: <297173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297173#issuecomment-2007254841
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Love the license clean up.

The failure is due to lang2nix tools using `lib.getLicenseFromSpdxId` which now doesn't know what `AGPL-3.0` is.

Proably needs some kind of aliase for this case not sure how they handel other invalid, deprecated and missing licenses.
