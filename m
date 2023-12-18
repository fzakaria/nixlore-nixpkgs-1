From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 18 Dec 2023 20:14:33 +0000
Message-ID: <275224.c1861525851@nixpkgs.nixlore.dev>
In-Reply-To: <275224@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#issuecomment-1861525851
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I'm sorry if the following questions will seem kind of silly but I struggle with some things regarding this PR:
>
>     1. Why should this package go in `pkgs/by-name/` and not in `pkgs/development/libraries/` since it is a C++ dev library closely related to `nlohmann_json` which already resides in `pkgs/development/libraries/`?

This is the new package name convention ([RFC140](https://github.com/NixOS/rfcs/pull/140)). Maybe you should have a look and see if there are already libraries in there. If yes, then I would kindly ask you to follow that pattern.

>     2. `<name>` here being the name of the package and `<version>` the version of said library?

Correct.

>     4. Sure! That would be great. Would that require an additional PR or should that be done in this PR but just as an additional commit before the package has been committed? I assume I should add myself in the `/maintainers/maintainer-list.nix` file.

Yes, you can make a commit within this PR with you added in the maintainers list.

>     5. I know it's wonky, but I'm not the original developer of the library and that is sadly the name the library uses pretty much everywhere, including in CMake when importing it.

Fair enough, since I don't know anything in there, I'll trust you in there.
