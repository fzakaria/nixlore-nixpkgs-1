From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 10:45:17 +0000
Message-ID: <421163.c3068925606@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3068925606
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that causes a build failure and not just a warning.

It doesn't cause a build failure. It causes an evaluation error, which can be opted out of using either the global opt-out or permittedInsecurePackages.
