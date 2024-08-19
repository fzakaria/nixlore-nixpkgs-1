From: "jonhoo" <jonhoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.20.0 -> 0.20.1
Date: Mon, 19 Aug 2024 08:36:39 +0000
Message-ID: <335192.c2295993964@nixpkgs.nixlore.dev>
In-Reply-To: <335192@nixpkgs.nixlore.dev>
References: <335192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335192#issuecomment-2295993964
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth pointing out that this mitigates https://github.com/NixOS/nixpkgs/issues/332957 for cargo-audit (which is also affected), as confirmed upstream in https://github.com/rustsec/rustsec/issues/1240.
