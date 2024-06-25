From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing preLVM LUKS devices should not be a fatal error in initrd stage1
Date: Tue, 25 Jun 2024 02:45:23 +0000
Message-ID: <322295.c2187848340@nixpkgs.nixlore.dev>
In-Reply-To: <322295@nixpkgs.nixlore.dev>
References: <322295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322295#issuecomment-2187848340
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding [`nofail`](https://www.freedesktop.org/software/systemd/man/latest/crypttab.html#nofail) to your luks device's `crypttabExtraOpts`?
