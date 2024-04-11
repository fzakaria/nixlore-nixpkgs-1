From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Thu, 11 Apr 2024 12:23:08 +0000
Message-ID: <302830.c2049578109@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#issuecomment-2049578109
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm confused, why was the same reasoning used to _remove_ dependencies in #291842, if the spurious warnings are not-so-spurious? And to be clear, it's _librist_ that depends on _cjson_, not OBS. Which is why _librist_ pulls in _cjson_:

https://github.com/NixOS/nixpkgs/blob/5767a044edcd59bbac7b00709ae2012e6cd1eab4/pkgs/development/libraries/librist/default.nix#L7

@natsukium  @jnsgruk thoughts?
