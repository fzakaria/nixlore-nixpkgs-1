From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: use patched util-linuxMinimal
Date: Sat, 17 May 2025 04:57:56 +0000
Message-ID: <407810.c2888081058@nixpkgs.nixlore.dev>
In-Reply-To: <407810@nixpkgs.nixlore.dev>
References: <407810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407810#issuecomment-2888081058
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/k3s I don't know nearly enough about k3s but it probably doesn't need systemd, NLS, or ncurses support for the 3-4 commands it runs in util-linux right? :wink:
