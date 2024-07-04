From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Thu, 04 Jul 2024 06:21:18 +0000
Message-ID: <324471.c2208198894@nixpkgs.nixlore.dev>
In-Reply-To: <324471@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#issuecomment-2208198894
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't you think this patch should be submitted upstream instead ?

it is fixed for db5, tho there are still a bunch of patches in nixpkgs for clang in that version as well, one being that main needs to return an int. the patches for the various db versions are clang-{db-version}.patch:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/db

and if i untar the source for db4 the dates are all `Apr 12 2010` and the homepage url points to https://www.oracle.com/database/technologies/related/berkeleydb.html so not sure where to send a patch to.

so i get the feeling that this version is pretty old so am not sure where to upstream the patch.
