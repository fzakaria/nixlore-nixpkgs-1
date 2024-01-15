From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.5 -> 1.4.1
Date: Mon, 15 Jan 2024 22:04:39 +0000
Message-ID: <281216.c1892811739@nixpkgs.nixlore.dev>
In-Reply-To: <281216@nixpkgs.nixlore.dev>
References: <281216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281216#issuecomment-1892811739
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from here:

https://github.com/koverstreet/bcachefs-tools/blob/master/build.nix#L49

Won't build without.

On Mon, Jan 15, 2024, at 10:14 PM, Will Fancher wrote:
>
>
> ***@***.**** commented on this pull request.
>
>
> In pkgs/tools/filesystems/bcachefs-tools/default.nix <https://github.com/NixOS/nixpkgs/pull/281216#discussion_r1452746926>:
>
> > -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="
>
> What's the deal with this change?
>
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/281216#pullrequestreview-1822259917>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAAIRF4QPXUVIGHPSJRQUPDYOWL3FAVCNFSM6AAAAABB3Y6BCCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTQMRSGI2TSOJRG4>.
> You are receiving this because you authored the thread.Message ID: ***@***.***>
>
