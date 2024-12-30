From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pysaml2
Date: Mon, 30 Dec 2024 05:34:18 +0000
Message-ID: <367976.c2565043409@nixpkgs.nixlore.dev>
In-Reply-To: <367976@nixpkgs.nixlore.dev>
References: <367976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-2565043409
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcaesar FYI, `matrix-synapse-unwrapped` add all optional-dependencies to nativeCheckInputs unconditionally, which cause `pysaml2` to be a dependency of `matrix-synapse`. Check out [matrix-synapse/default.nix](https://github.com/NixOS/nixpkgs/blob/070ae1c71fccb5b4ac16775717a5bee7c988e865/pkgs/servers/matrix-synapse/default.nix#L152)
