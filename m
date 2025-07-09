From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpytorch: mark as broken due to segfaults
Date: Wed, 09 Jul 2025 21:37:38 +0000
Message-ID: <423834.c3054153235@nixpkgs.nixlore.dev>
In-Reply-To: <423834@nixpkgs.nixlore.dev>
References: <423834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423834#issuecomment-3054153235
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't make sense to mark package as broken if metrics computation in sklearn using cython is not working. We can just apply `doCheck = !stdenv.isDarwin`.
