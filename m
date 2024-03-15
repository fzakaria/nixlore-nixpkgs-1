From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openllm-core: 0.4.41 -> 0.4.44
Date: Fri, 15 Mar 2024 21:46:30 +0000
Message-ID: <293132.c2000495304@nixpkgs.nixlore.dev>
In-Reply-To: <293132@nixpkgs.nixlore.dev>
References: <293132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293132#issuecomment-2000495304
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change caused minor eval failure for `optional-dependencies`. Proposed the fix as https://github.com/NixOS/nixpkgs/pull/296264
