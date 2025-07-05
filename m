From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher: error parsing derivation '/nix/store/qkkaxqqi8gcli4bpx2p22vkl9cjbjhvi-mcpelauncher-ui-qt-1.4.0-qt6.drv': error: expected string 'D'
Date: Sat, 05 Jul 2025 01:33:46 +0000
Message-ID: <422573.c3037622847@nixpkgs.nixlore.dev>
In-Reply-To: <422573@nixpkgs.nixlore.dev>
References: <422573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422573#issuecomment-3037622847
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like your disk or partition is broken. Have you tried `nix store verify --all`?
