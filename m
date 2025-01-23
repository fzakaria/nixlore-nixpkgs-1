From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freesweep: 1.0.2 -> 1.0.2-unstable-2024-04-19
Date: Thu, 23 Jan 2025 11:18:01 +0000
Message-ID: <373800.c2609543107@nixpkgs.nixlore.dev>
In-Reply-To: <373800@nixpkgs.nixlore.dev>
References: <373800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373800#issuecomment-2609543107
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be versioned as `1.0.2-unstable-2024-04-19` instead:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

> If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
>
> Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
