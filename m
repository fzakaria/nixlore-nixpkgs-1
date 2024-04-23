From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Use cmakeFlagsArray instead of cmakeFlags
Date: Tue, 23 Apr 2024 16:09:18 +0000
Message-ID: <306296.c2072834573@nixpkgs.nixlore.dev>
In-Reply-To: <306296@nixpkgs.nixlore.dev>
References: <306296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306296#issuecomment-2072834573
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for this. It most likely broke when enabling __structuredAttrs. Would you mind adding a test in pkgs/applications/editors/neovim/tests/default.nix to check that it can work with PUC lua ?
