From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 7.2.1 -> 7.2.3
Date: Mon, 22 Jul 2024 15:31:53 +0000
Message-ID: <328437.r2191906227@nixpkgs.nixlore.dev>
In-Reply-To: <328437@nixpkgs.nixlore.dev>
References: <328437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328437#pullrequestreview-2191906227
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These look to be the correct hashes, but the output of `recyclarr --version` is 7.0.0 rather than 7.1.1. Seems to be a problem with upstream. 

Not yet ready for merge. I think instead, we should build from source - https://github.com/NixOS/nixpkgs/pull/259609 has the necessary changes (and also updates to 7.1.1)
