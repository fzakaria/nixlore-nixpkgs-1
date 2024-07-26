From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempita: drop nose dependency
Date: Fri, 26 Jul 2024 16:36:28 +0000
Message-ID: <330004.r2202265666@nixpkgs.nixlore.dev>
In-Reply-To: <330004@nixpkgs.nixlore.dev>
References: <330004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330004#pullrequestreview-2202265666
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There’s a 2021 upstream release that seems to support Python 3, maybe we should switch to that rather than using this random fork if we want to keep this package?

However, the only reverse dependency in‐tree is `python3Packages.sqlalchemy-migrate`, which is marked broken because it doesn’t support newer SQLAlchemy versions. Perhaps we should simply drop instead.
