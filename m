From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: use given package for dockerCompat
Date: Sun, 21 Jul 2024 23:55:20 +0000
Message-ID: <267321.c2241821295@nixpkgs.nixlore.dev>
In-Reply-To: <267321@nixpkgs.nixlore.dev>
References: <267321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267321#issuecomment-2241821295
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Defining a package that isn't the default results in `podman-compat` linking to either a different version or to no installed version at all.

What do you mean by "no installed version at all?" It should still be pointing to *a* Podman.
