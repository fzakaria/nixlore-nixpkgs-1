From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitwatch: add missing runtime dependencies
Date: Sun, 19 Jan 2025 01:18:41 +0000
Message-ID: <374343.c2600377838@nixpkgs.nixlore.dev>
In-Reply-To: <374343@nixpkgs.nixlore.dev>
References: <374343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374343#issuecomment-2600377838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! Sorry for mistakes

Not really your fault IMO, even `nix-shell --pure` will still add `stdenv` to the shell closure, which masks the problem
