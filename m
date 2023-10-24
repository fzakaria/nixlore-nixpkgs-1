From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.forgejo: test backup/dump service; nixos/forgejo: pass {env}`GIT_PROTOCOL` via ssh to forgejo; nixosTests.forgejo: test git wire protocol version
Date: Tue, 24 Oct 2023 17:28:18 +0000
Message-ID: <263046.r1695492603@nixpkgs.nixlore.dev>
In-Reply-To: <263046@nixpkgs.nixlore.dev>
References: <263046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263046#pullrequestreview-1695492603
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Neat! That looks like it could allow me to drop the `git+ssh://` prefix, that I'm using so far for my forgejo repos.

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
