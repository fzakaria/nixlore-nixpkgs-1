From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocserv: "error in crypt()" in ocpasswd
Date: Wed, 28 Oct 2026 16:02:23 +0000
Message-ID: <333428.c6474000528@nixpkgs.nixlore.dev>
In-Reply-To: <333428@nixpkgs.nixlore.dev>
References: <333428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333428#issuecomment-6474000528
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug still exists with applications linking against `libxcrypt` like `htpasswd` and `ocpasswd` failing to hash sha256 passwords
