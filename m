From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Wed, 24 Jul 2024 18:01:17 +0000
Message-ID: <324471.rc1690223334@nixpkgs.nixlore.dev>
In-Reply-To: <324471.rc1689592577@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.rc1689592577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1690223334
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch

it is the db 4.8 clang patch which fixes similar issues in the same file. eg: main not returning an int. i wouldn't be surprised if new gcc needs all the same fixes in this file too. and the naming matches the other autoconf patches for the db 5.3 and db 6.0.

i'm not quite sure what you're asking for -- a re-organization of the package to rename the patches and test them all on new versions of gcc to split out the intersection of fixes needed by both gcc and clang so the patch can be named appropriately?

maybe just renaming `autoconf-modernization-<db-version>` or something?

thanks for taking a look.
