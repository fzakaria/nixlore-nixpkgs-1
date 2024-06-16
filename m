From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: enable cross compilation
Date: Sun, 16 Jun 2024 08:10:33 +0000
Message-ID: <286473.c2171184732@nixpkgs.nixlore.dev>
In-Reply-To: <286473@nixpkgs.nixlore.dev>
References: <286473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286473#issuecomment-2171184732
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#pkgsCross.mipsel-linux-gnu.cmake` built for me.
