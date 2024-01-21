From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpaper: 1.1.28 -> 1.1.29
Date: Sun, 21 Jan 2024 16:28:24 +0000
Message-ID: <282475.r1835374852@nixpkgs.nixlore.dev>
In-Reply-To: <282475@nixpkgs.nixlore.dev>
References: <282475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282475#pullrequestreview-1835374852
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix build .#libpaper` works correctly here on `x86_64-linux`. Resulting files look fine :+1:

I haven't tried an application that uses `libpaper`. I found `tuxpaint` uses `libpaper`, but its dependencies took too long to build locally.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
