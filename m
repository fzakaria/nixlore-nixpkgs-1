From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add missing man output for cgitrc to cgit package
Date: Wed, 04 Dec 2024 13:34:10 +0000
Message-ID: <361724.c2517417512@nixpkgs.nixlore.dev>
In-Reply-To: <361724@nixpkgs.nixlore.dev>
References: <361724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361724#issuecomment-2517417512
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you have cgit installed?  Having the man page in a dedicated output shouldn't be required, and actually breaks finding the man page when the package is used in a nix-shell.
