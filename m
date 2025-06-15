From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc-bootstrap: 1.28.1, 1.30.0 -> 1.41.0, ldc: 1.40.1 -> 1.41.0
Date: Sun, 15 Jun 2025 13:53:50 +0000
Message-ID: <414928.c2973884575@nixpkgs.nixlore.dev>
In-Reply-To: <414928@nixpkgs.nixlore.dev>
References: <414928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414928#issuecomment-2973884575
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `find ./demos/gtkD/TestWindow -type f -exec sed -i 's/debug(1)/debug(trace)/g' {} +` from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=gtkd should fix the error for `gtkd`?
