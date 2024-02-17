From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomadnet: 0.4.5 -> 0.4.6
Date: Sat, 17 Feb 2024 15:11:18 +0000
Message-ID: <289536.c1950232413@nixpkgs.nixlore.dev>
In-Reply-To: <289536@nixpkgs.nixlore.dev>
References: <289536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289536#issuecomment-1950232413
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I postponed the `nodadnet` update still the Python 3.12 set is in better shape. The update is part of #288996 already.

Hint: The commit message of Python packages should prefixed with `python31XPackages`. Doing this, e.g., `python312Packages`, will also trigger the CI to build the package.
