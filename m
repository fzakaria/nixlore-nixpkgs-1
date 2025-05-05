From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: preserve `packageOverrides` for `python3` in the `<pkg>.override` interface
Date: Mon, 05 May 2025 02:44:47 +0000
Message-ID: <404227.c2849774788@nixpkgs.nixlore.dev>
In-Reply-To: <404227@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227#issuecomment-2849774788
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt: @ShamrockLee is showing me an approach to a question I've posted over the last couple weeks in matrix, [this issue](https://github.com/NixOS/nixpkgs/issues/401010), and [the community forum](https://discourse.nixos.org/t/python-possible-to-override-packageoverrides/63855/3); I think this example serves to demonstrate an approach that would allow `packageOverrides` to work for healthchecks going forward.

> why don't we apply the override to the package

Do you mean by changing the `python3.override` section of the package itself?
