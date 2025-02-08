From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Sat, 08 Feb 2025 03:05:38 +0000
Message-ID: <379188.c2644455344@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2644455344
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Yet I think it makes a better interface (for user overriding) to alter the behavior in `all-packages.nix` rather than in the recipe file, because the choice between "static" and "dynamic" in Nixpkgs is usually made in a "coarse-grained" manner.
