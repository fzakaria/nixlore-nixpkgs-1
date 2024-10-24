From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: properly build with new meson build files
Date: Thu, 24 Oct 2024 12:08:43 +0000
Message-ID: <350153.c2435107445@nixpkgs.nixlore.dev>
In-Reply-To: <350153@nixpkgs.nixlore.dev>
References: <350153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350153#issuecomment-2435107445
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix KeepassXC, but GPG is still broken.

Edit: rebuilding the configuration a second time fixed the problem.
