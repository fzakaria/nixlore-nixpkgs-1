From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-artwork.wallpapers.*: Update
Date: Thu, 10 Apr 2025 21:06:38 +0000
Message-ID: <396390.c2795168421@nixpkgs.nixlore.dev>
In-Reply-To: <396390@nixpkgs.nixlore.dev>
References: <396390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396390#issuecomment-2795168421
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is this a rule of thumb anyways throughout the `0-unstable-*` versioning scheme?

https://github.com/NixOS/nixpkgs/blob/0f2176b095b4f15b0defa54e6bfc715740b27013/pkgs/README.md#versioning

> - If a package is a commit from a repository without a version assigned, then the `version` attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date *must* be in `"YYYY-MM-DD"` format.
> 
>   Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

Now granted, the format in this file is abit weird & different, but I think it makes sense to keep the date part of these rules: Use the date of the commit that you're fetching for the source.
