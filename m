From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llama-index-readers-json: 0.1.2 -> 0.1.5
Date: Mon, 25 Mar 2024 23:09:24 +0000
Message-ID: <298067.c2019081427@nixpkgs.nixlore.dev>
In-Reply-To: <298067@nixpkgs.nixlore.dev>
References: <298067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298067#issuecomment-2019081427
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is that not good enough?
> 
> Doesn't for work for the bots and `nix-update` as the source was a mono repo, thus only manual update would work reliable. Same issues as with `google-cloud-*`, `mypy-boto3-*`, `types-aioboto-*` and others.

Thank you. I was wondering what the standard was for handling a family of add-ons from a monorepo.
