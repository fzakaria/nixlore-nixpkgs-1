From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: 2.42.11 -> 2.42.12
Date: Sat, 18 May 2024 17:47:20 +0000
Message-ID: <312036.c2118898968@nixpkgs.nixlore.dev>
In-Reply-To: <312036@nixpkgs.nixlore.dev>
References: <312036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312036#issuecomment-2118898968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are already building others since https://github.com/NixOS/nixpkgs/pull/308976

AFAICS, `builtin_loaders` did not change for ages.

And we should definitely not make the others built-in since we will move them to a separate package pretty later.
