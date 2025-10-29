From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby pkgs: Source locally installed gems is ignoring because it is missing extensions
Date: Wed, 29 Oct 2025 17:58:45 +0000
Message-ID: <416743.c3462891911@nixpkgs.nixlore.dev>
In-Reply-To: <416743@nixpkgs.nixlore.dev>
References: <416743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416743#issuecomment-3462891911
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can see, the 25.11. default ruby 3.3.9 is broken at all and incompatible with openssl 3.6: https://github.com/NixOS/nixpkgs/issues/456753

The 3.4 ruby was bumped recently and therefore maybe solve this particular issue? The 3.3.9 is old and there is 3.3.10 already
