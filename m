From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Tue, 28 Nov 2023 09:17:04 +0000
Message-ID: <267525.c1829403443@nixpkgs.nixlore.dev>
In-Reply-To: <267525@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#issuecomment-1829403443
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use buildNpmPackage for the new node package.

Would you mind elaborating on this? Are these kinds of development node packages no longer supposed to go into `pkgs/development/node-packages`?
