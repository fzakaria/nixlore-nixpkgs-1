From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Sat, 02 Dec 2023 17:57:47 +0000
Message-ID: <267525.c1837216212@nixpkgs.nixlore.dev>
In-Reply-To: <267525@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#issuecomment-1837216212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are these kinds of development node packages no longer supposed to go into `pkgs/development/node-packages`?

Yes, because it is a giant mess and very hard to maintain and generate.
