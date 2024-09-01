From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyatmo: 8.0.3 -> 8.1.0
Date: Sun, 01 Sep 2024 05:47:26 +0000
Message-ID: <336492.r2274211729@nixpkgs.nixlore.dev>
In-Reply-To: <336492@nixpkgs.nixlore.dev>
References: <336492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336492#pullrequestreview-2274211729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `postPatch` with `pythonRelaxDeps`.
Use `build-system` and `dependencies`.
