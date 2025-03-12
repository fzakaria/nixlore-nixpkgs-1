From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: 0.237 -> 0.243
Date: Wed, 12 Mar 2025 14:53:09 +0000
Message-ID: <388951.c2718165229@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951#issuecomment-2718165229
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taranarmo thanks for updating and want to join as maintainer :-)

I can see the build is failing (see above). Looks like test `TestVenvSuccess` fails with missing `uv`. Maybe it helps to add `uv` to check inputs?
