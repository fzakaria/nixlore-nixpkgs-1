From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Thu, 11 Jul 2024 10:50:49 +0000
Message-ID: <325391.c2222617604@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2222617604
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how it's able to work even when the `/run/secret` patch revert is not applied...

Anyway, found a problem and created a PR in upstream: https://github.com/mealie-recipes/mealie/pull/3882

Not really sure it's the problem, but was a low hanging fruit.
Could you add `https://patch-diff.githubusercontent.com/raw/mealie-recipes/mealie/pull/3882.patch` to your patches and try again ?
