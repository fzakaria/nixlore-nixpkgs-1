From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Wed, 25 Jun 2025 21:41:44 +0000
Message-ID: <420038.c3006239642@nixpkgs.nixlore.dev>
In-Reply-To: <420038@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#issuecomment-3006239642
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also re-run `nix fmt` in your checkout of `nixpkgs` to fix the formatting error. It will only affect the packages you've changed, which should specifically be `input-leap`.
