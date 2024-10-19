From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernel + firmware updates for 2024-10-17
Date: Sat, 19 Oct 2024 17:22:35 +0000
Message-ID: <349289.c2424098677@nixpkgs.nixlore.dev>
In-Reply-To: <349289@nixpkgs.nixlore.dev>
References: <349289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349289#issuecomment-2424098677
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This break cross-compilation; it needs to use `buildPackages.findutils` and `buildPackages.writeShellScriptBin` in the git stub.
