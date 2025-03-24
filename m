From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix missing 'passwd' executable
Date: Mon, 24 Mar 2025 09:42:59 +0000
Message-ID: <370546.c2747491429@nixpkgs.nixlore.dev>
In-Reply-To: <370546@nixpkgs.nixlore.dev>
References: <370546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370546#issuecomment-2747491429
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please handle this the same way as other utilities needed by qemu-ga.  Fixing it in just the NixOS module means it won't be fixed when used outside of the NixOS module.
