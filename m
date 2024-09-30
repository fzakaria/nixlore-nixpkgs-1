From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama (aarch64-darwin, sandbox)
Date: Mon, 30 Sep 2024 00:35:18 +0000
Message-ID: <345333.c2381780634@nixpkgs.nixlore.dev>
In-Reply-To: <345333@nixpkgs.nixlore.dev>
References: <345333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345333#issuecomment-2381780634
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try building with `--option sandbox false` (or whatever the nix3 equivalent is)?
