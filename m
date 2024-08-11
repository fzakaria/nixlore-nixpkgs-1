From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Sun, 11 Aug 2024 14:18:04 +0000
Message-ID: <333900.c2282776773@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-2282776773
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One use case is having a derivation of form `${pname}-${version}` without the `-source` suffix. Maybe it is also the only one? Now that I think of it, it might be better to make the argument a boolean instead.
