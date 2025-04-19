From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ray: 2.38.0 -> 2.39.0
Date: Sat, 19 Apr 2025 08:26:19 +0000
Message-ID: <357548.c2816607388@nixpkgs.nixlore.dev>
In-Reply-To: <357548@nixpkgs.nixlore.dev>
References: <357548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357548#issuecomment-2816607388
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4dc27d25a7e5661de4281993eeeef23fba56f1ec also introduced infinite recursion in `python3Packages.ray.optional-dependencies.all`. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/399997
