From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Sun, 10 Dec 2023 20:10:39 +0000
Message-ID: <273238.c1849069575@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#issuecomment-1849069575
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build the package locally with `nix-build /path/to/nixpkgs -A simplex-chat`, can also install it with `nix-env -f /path/to/nixpkgs -iA simplex-chat`, but CI fails for some reason :(.
