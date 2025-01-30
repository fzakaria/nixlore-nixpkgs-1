From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-hall: fix cross build
Date: Thu, 30 Jan 2025 21:05:02 +0000
Message-ID: <377762.c2625592595@nixpkgs.nixlore.dev>
In-Reply-To: <377762@nixpkgs.nixlore.dev>
References: <377762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377762#issuecomment-2625592595
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The guile package doesn't cross compiles

I build `nix build -L .#pkgsCross.armv7l-hf-multiplatform.guile-hall` on macos and that's OK. What platform you are trying to cross compile for?
