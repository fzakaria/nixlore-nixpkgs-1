From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k9s: 0.31.5 -> 0.31.7
Date: Fri, 26 Jan 2024 00:19:10 +0000
Message-ID: <281794.c1911209131@nixpkgs.nixlore.dev>
In-Reply-To: <281794@nixpkgs.nixlore.dev>
References: <281794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281794#issuecomment-1911209131
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281794` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- k9s

LGTM

Darwin failure matches https://hydra.nixos.org/build/246706230, lets not block the bump and defer fixing it to a separate PR
