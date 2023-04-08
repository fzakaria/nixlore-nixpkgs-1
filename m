From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple imports of the same NixOS module not allowed with flake
Date: Sat, 08 Apr 2023 02:21:42 +0000
Message-ID: <340361.c2336415604@nixpkgs.nixlore.dev>
In-Reply-To: <340361@nixpkgs.nixlore.dev>
References: <340361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340361#issuecomment-2336415604
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this by creating a new module E that imports D from a flake. Then I modify B & C to import E instead of importing D directly.
