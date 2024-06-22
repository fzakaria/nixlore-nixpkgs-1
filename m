From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 22 Jun 2024 11:03:12 +0000
Message-ID: <315139.c2183980856@nixpkgs.nixlore.dev>
In-Reply-To: <315139@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#issuecomment-2183980856
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the meta section to match the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) and adjusted the package description.
I removed `xdg-user-dirs` from `buildInputs` and added it to `PATH` using `extraWrapProgramArgs` and also switched to using the `copyDesktopItems` hook instead of copying the desktop file in `postInstall`.
