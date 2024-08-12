From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: `cannot open display` under wayland
Date: Mon, 12 Aug 2024 15:51:34 +0000
Message-ID: <333964.c2284338340@nixpkgs.nixlore.dev>
In-Reply-To: <333964@nixpkgs.nixlore.dev>
References: <333964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333964#issuecomment-2284338340
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo` clears the env, don't use it here.
try strace-ing or something.
