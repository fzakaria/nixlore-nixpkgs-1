From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv Rust fixes
Date: Fri, 17 Nov 2023 22:04:53 +0000
Message-ID: <268168.c1817171908@nixpkgs.nixlore.dev>
In-Reply-To: <268168@nixpkgs.nixlore.dev>
References: <268168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268168#issuecomment-1817171908
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this works fine with a package that I maintain that depends on `rustc-wasm32`. The `wasi` config threw me off at first until I read the commit message, maybe adding a small comment there is warranted.
