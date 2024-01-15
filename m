From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Mon, 15 Jan 2024 22:17:22 +0000
Message-ID: <281023.r1822301142@nixpkgs.nixlore.dev>
In-Reply-To: <281023@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#pullrequestreview-1822301142
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
─❯ /nix/store/c5v5c642p46sdfxhr767dj0j77yprsis-kanidm-1.1.0-rc.15/bin/kanidm version
kanidm 1.1.0-rc.15
2024-01-15T21:12:45.736526Z DEBUG kanidm: Using 24 worker threads
```
Result of `nixpkgs-review pr 281023` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kanidm

-----

Result of `nixpkgs-review pr 281023` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kanidm

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
