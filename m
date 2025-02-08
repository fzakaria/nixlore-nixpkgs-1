From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Sat, 08 Feb 2025 11:37:38 +0000
Message-ID: <369799.r2603557179@nixpkgs.nixlore.dev>
In-Reply-To: <369799@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#pullrequestreview-2603557179
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM now, and binary executes on my machine
Edit: you have a merge conflict that seems to be happening due to 0cd04d30366f52fe9dd7664fb7decf4b93b1d789, which changed the `rev` to `tag` already, rebasing on master and resolving the conflict should make the PR mergable.

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
