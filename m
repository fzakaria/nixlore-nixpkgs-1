From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cibuildwheel: init at 4.2.0
Date: Mon, 25 Aug 2025 11:12:19 +0000
Message-ID: <423815.c3219846587@nixpkgs.nixlore.dev>
In-Reply-To: <423815@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815#issuecomment-3219846587
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a bit of a funny happening here where the (freshly rebased onto) master has https://github.com/NixOS/nixpkgs/commit/928d75540aa6d7ec5bf01a7d439d857087b332aa but nixos-unstable has https://github.com/NixOS/nixpkgs/commit/ac7917005d63d32011f8723f1adfa386623aea6a, meaning you can't actually apply this as-is using e.g. [nixpkgs-patcher](https://github.com/gepbird/nixpkgs-patcher)
