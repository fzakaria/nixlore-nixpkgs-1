From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.11.3 -> 3.12.0
Date: Wed, 14 May 2025 05:17:16 +0000
Message-ID: <399385.c2878704776@nixpkgs.nixlore.dev>
In-Reply-To: <399385@nixpkgs.nixlore.dev>
References: <399385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399385#issuecomment-2878704776
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi The `build-clang` patch needs to be removed because it is included in upstream now and it cannot be applied anymore.

Great catch! Dropped the patch. `pkgsLLVM.nlohmann_json` builds now locally.
