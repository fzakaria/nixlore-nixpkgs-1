From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: documentation is incorrect about upstream options
Date: Fri, 14 Mar 2025 10:30:32 +0000
Message-ID: <389478.c2724271239@nixpkgs.nixlore.dev>
In-Reply-To: <389478@nixpkgs.nixlore.dev>
References: <389478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389478#issuecomment-2724271239
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conversion is handled by `pkgs.formats.ini`, which does featue a `listsAsDuplicateKeys` parameter

https://github.com/NixOS/nixpkgs/blob/ef00cc48803d9f718f44bde8fe6c1b07cf1a8fe9/pkgs/pkgs-lib/formats.nix#L134-L139

This would very likely be of use, but I don't know how to test this, so I can't make sure whether it works or not
