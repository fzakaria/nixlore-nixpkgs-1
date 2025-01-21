From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unleash-client-haskell-core: Jailbreak
Date: Tue, 21 Jan 2025 08:02:48 +0000
Message-ID: <375324.c2603903978@nixpkgs.nixlore.dev>
In-Reply-To: <375324@nixpkgs.nixlore.dev>
References: <375324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375324#issuecomment-2603903978
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Ideally your commit message begin with an actual attribute path, i.e. in this case haskellPackages.unleah-client-haskell-core: … (hopefully everything still fits in a commit message).

Done.

> Can you open an issue upstream about the bounds and link it in a comment above the override. That way we know when the override can be cleaned up.

Done. The bounds are already fixed upstream, it's just not released to Hackage yet.
