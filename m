From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 09:51:29 +0000
Message-ID: <316608.c2144768473@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144768473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently is a tire fire for everyone switching to it

I've updated probably 25 VMs all with certs and didn't run into an problems and already forgot that this was a problem 4 months ago. I assume this is only a problem if you have the account ID in the caa record or if you have way to many http challenge certs with different accounts.

> IMHO we should fix this whitespace and backport it to stable, assuming there's more people who didn't yet upgrade to the latest release vs that did.

We cannot just do that, as that would cause the opposite direction for anyone on unstable for the last 4 months, that already migrated or that recently installed 24.05.
We probably need some state convergence.
