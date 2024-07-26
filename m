From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Package.sure: drop nose dependency
Date: Fri, 26 Jul 2024 16:49:13 +0000
Message-ID: <330012.r2202285647@nixpkgs.nixlore.dev>
In-Reply-To: <330012@nixpkgs.nixlore.dev>
References: <330012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330012#pullrequestreview-2202285647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please migrate to `pyproject = true;` at the same time.

Maybe we should consider bumping this to 3.0a2, which seems to have removed the nose dependency entirely. I don’t know if it has breaking changes or not, though.
