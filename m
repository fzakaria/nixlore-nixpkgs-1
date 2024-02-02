From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update x86_64-unknown-linux-musl bootstrap-files
Date: Fri, 02 Feb 2024 22:25:13 +0000
Message-ID: <285906.c1924793633@nixpkgs.nixlore.dev>
In-Reply-To: <285906@nixpkgs.nixlore.dev>
References: <285906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285906#issuecomment-1924793633
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested successfully on `pkgsMusl.hello`.

The major changes in this bootstrap update are:
- switch from `wdtz.org` to `tarballs.nixos.org`
- update of a bootstrap seed from 2018 to 2024
