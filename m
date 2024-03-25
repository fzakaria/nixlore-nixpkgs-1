From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llama-index-readers-json: 0.1.2 -> 0.1.5
Date: Mon, 25 Mar 2024 22:23:20 +0000
Message-ID: <298067.c2019024342@nixpkgs.nixlore.dev>
In-Reply-To: <298067@nixpkgs.nixlore.dev>
References: <298067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298067#issuecomment-2019024342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that not good enough?

Doesn't for work for the bots and `nix-update` as the source was a mono repo, thus only manual update would work reliable. Same issues as with `google-cloud-*`, `mypy-boto3-*`, `types-aioboto-*` and others.
