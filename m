From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `nixfmt-classic` from `updateScript`
Date: Wed, 15 Jan 2025 06:37:37 +0000
Message-ID: <373942.rc1916012681@nixpkgs.nixlore.dev>
In-Reply-To: <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
References: <373942@nixpkgs.nixlore.dev> <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373942#discussion_r1916012681
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
> @@ -81,7 +79,6 @@ stdenv.mkDerivation rec {
>         latestDate="$(curl -L -s https://api.github.com/repos/paulp/sbt-extras/commits/$latestSha | jq '.commit.committer.date' | sed 's|"\(.*\)T.*|\1|g')"
>         update-source-version ${pname} "$latestSha" --version-key=rev
>         update-source-version ${pname} "$latestDate" --ignore-same-hash
> -       nixfmt "$default_nix"

Same here too (can't select the appropriate line).
