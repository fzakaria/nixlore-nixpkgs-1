From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 18:25:40 +0000
Message-ID: <330471.c2254221072@nixpkgs.nixlore.dev>
In-Reply-To: <330471@nixpkgs.nixlore.dev>
References: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471#issuecomment-2254221072
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically this is a limitation when we don't use `__structuredAttrs`.
See #114044 for a similar issue.
