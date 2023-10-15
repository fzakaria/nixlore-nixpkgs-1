From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Sun, 15 Oct 2023 19:41:18 +0000
Message-ID: <261137.c1763485541@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1763485541
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks to @lilyinstarlight I just noticed some cases that weren't handled by `npm-lockfile-fix` yet and fixed them in [jeslie0/npm-lockfile-fix#3](https://github.com/jeslie0/npm-lockfile-fix/pull/3) @lucasew It looks like those fixes should work for your PR, too.

![Screenshot_20231015-163543](https://github.com/NixOS/nixpkgs/assets/15693688/d21e47f8-0e8a-466f-8672-3d45da76b15f)

Yayy progress!!! That PR solves the issue. 

I just pushed the new version.
