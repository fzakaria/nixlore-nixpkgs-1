From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 04 Mar 2025 19:40:50 +0000
Message-ID: <384691.c2698729424@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2698729424
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt, while I don't have an overly specific analysis for you as to why the vet check fails, I'd like to point out that mumble is a "package" of packages, i.e. it provides not only mumble, but also at least murmur.
There are several other packages like this, texinfo and boost come to mind. So it might be worthwhile to have a look at the differences how these packages are constructed and "published" in pkgs/top-level/all-packages.
