From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.4.3 -> 1.4.5
Date: Fri, 16 Feb 2024 15:51:19 +0000
Message-ID: <289028.c1948699004@nixpkgs.nixlore.dev>
In-Reply-To: <289028@nixpkgs.nixlore.dev>
References: <289028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289028#issuecomment-1948699004
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is `staging-23.11` for these situations.

Thanks, I figured that out, was carried away with staging problems on Darwin I mentioned earlier. Will test if Nix builds with the new version in 23.11 and will open separate PR (it does not backport automatically due to versions difference).
