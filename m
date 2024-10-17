From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-studio-plugins.obs-multi-rtmp
Date: Thu, 17 Oct 2024 19:53:07 +0000
Message-ID: <349178.c2420403601@nixpkgs.nixlore.dev>
In-Reply-To: <349178@nixpkgs.nixlore.dev>
References: <349178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349178#issuecomment-2420403601
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
>
> Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

We can include this fix in upstream in nixpkgs before they make a release.
