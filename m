From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 18 Dec 2023 19:39:23 +0000
Message-ID: <275224.c1861439089@nixpkgs.nixlore.dev>
In-Reply-To: <275224@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#issuecomment-1861439089
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi !
>
> Thanks for your first contribution!
>
> Things left to do:
>
>     1. Move your file in `pkgs/by-name/...` and remove the entry from `all-packages.nix`
>
>     2. The PR title should be: `<name>: init at <version>`
>
>     3. The commit message should be identical to the PR title
>
>     4. It would be nice to have you as maintainer, therefore a commit to add yourself in the maintainers file (`maintainers: add br337`) needs to be made before the current commit.
>
>     5. The `pname` looks wonky, why is it containing the name of one of its dependency ?
>
>
> Let me know if you need some help!

Hi, I'm sorry if the following questions will seem kind of silly but I struggle with some things regarding this PR:

1. Why should this package go in `pkgs/by-name/` and not in `pkgs/development/libraries/` since it is a C++ dev library closely related to `nlohmann_json` which already resides in `pkgs/development/libraries/`?
2. `<name>` here being the name of the package and `<version>` the version of said library?
3. Noted! :smiley:
4. Sure! That would be great. Would that require an additional PR or should that be done in this PR but just as an additional commit before the package has been committed? I assume I should add myself in the `/maintainers/maintainer-list.nix` file.
5. I know it's wonky, but I'm not the original developer of the library and that is sadly the name the library uses pretty much everywhere, including in CMake when importing it.
