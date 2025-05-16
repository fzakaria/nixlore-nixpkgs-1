From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cargo-public-api: add `rustup` to `buildInputs`
Date: Fri, 16 May 2025 20:26:39 +0000
Message-ID: <407570.c2887617359@nixpkgs.nixlore.dev>
In-Reply-To: <407570@nixpkgs.nixlore.dev>
References: <407570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407570#issuecomment-2887617359
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think patching is the best way to go here tbh, alternatives like making a Rustup shim are too error prone.
