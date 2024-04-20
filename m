From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Sat, 20 Apr 2024 16:39:12 +0000
Message-ID: <293817.c2067724900@nixpkgs.nixlore.dev>
In-Reply-To: <293817@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#issuecomment-2067724900
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed build error. I needed to copy the `package.json` into nixpkgs as Hydra has a problem with IFD which I didn't know cause on my machine it worked perfectly. Should be finished now.
