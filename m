From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: use vendored grpc for XLA to fix build
Date: Fri, 15 Dec 2023 11:01:20 +0000
Message-ID: <274333.c1857689895@nixpkgs.nixlore.dev>
In-Reply-To: <274333@nixpkgs.nixlore.dev>
References: <274333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274333#issuecomment-1857689895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures:
- `rlax` fails because it depends on `plotnine` which is broken.
- `aesara` was already failing for the same reason (some tests fail) back when `jaxlib` was not broken. (tested @666fc80e7b2afb570462423cb0e1cf1a3a34fedd)
- `aeppl` depends on `aesara`
