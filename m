From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: use patched util-linuxMinimal
Date: Sat, 31 May 2025 06:56:48 +0000
Message-ID: <407810.c2924534444@nixpkgs.nixlore.dev>
In-Reply-To: <407810@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810#issuecomment-2924534444
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yikes - I've got a fix. That set of tests didn't even eval before, but now it's angry about the recurseForDerivations we added.
