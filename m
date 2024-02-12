From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.levenshtein: 0.24.0 -> 0.25.0
Date: Mon, 12 Feb 2024 07:37:21 +0000
Message-ID: <288157.c1938174104@nixpkgs.nixlore.dev>
In-Reply-To: <288157@nixpkgs.nixlore.dev>
References: <288157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288157#issuecomment-1938174104
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `pbr` is still broken on Python 3.12
- `pypemicro` for `pynitrokey` is `unfree`
- `pyarrow` still uses `distutils`
