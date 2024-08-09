From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: use _experimental-update-script-combinators
Date: Fri, 09 Aug 2024 13:13:50 +0000
Message-ID: <333278.c2277919935@nixpkgs.nixlore.dev>
In-Reply-To: <333278@nixpkgs.nixlore.dev>
References: <333278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333278#issuecomment-2277919935
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased it to use `_experimental-update-script-combinators.sequence`. Could you let me know if the usage is correct?

For instance:

1. Is it ok to update a derivation from another --- in this case, to update `hare` through `harec`, as the latter is the bootstrap compiler of the former ---?
2. What warrants the usage of `{ command = ["rm" "update-git-commits.txt"]; }` on the [example given](https://github.com/NixOS/nixpkgs/blob/f36699f1551ef934fe89e605d7483b075a220002/pkgs/applications/networking/remote/xrdp/default.nix#L157-L161)? Should it be used here?
