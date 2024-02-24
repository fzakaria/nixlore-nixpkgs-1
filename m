From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix40: remove vestiges in package-config.nix
Date: Sat, 24 Feb 2024 22:10:02 +0000
Message-ID: <291197.c1962743579@nixpkgs.nixlore.dev>
In-Reply-To: <291197@nixpkgs.nixlore.dev>
References: <291197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291197#issuecomment-1962743579
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh boy, sorry I missed this one 😦

As merger of the PR, sorry I missed it too!

The check in ["Steps to remove a package from Nixpkgs"](https://github.com/NixOS/nixpkgs/blob/f53e2f09073b500247e66cdf09fcefa0c79181e3/pkgs/README.md#deprecatingremoving-packages) passes, and so doesn't catch these issues.

Is there an additional check we can add to the package deprecation checklist to catch this error?
