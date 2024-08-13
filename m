From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update s390x-unknown-linux-gnu bootstrap-files
Date: Tue, 13 Aug 2024 20:13:27 +0000
Message-ID: <334334.r2236491006@nixpkgs.nixlore.dev>
In-Reply-To: <334334@nixpkgs.nixlore.dev>
References: <334334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334334#pullrequestreview-2236491006
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirm file hashes have the same values when I run `$ ./maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=s390x-unknown-linux-gnu` locally.

/cc @lovesegfault who can upload binaries. Currently s390 binaries are not uploaded to `tarballs.nixos.org` at all as we found out in https://github.com/NixOS/nixpkgs/pull/332462.

Reviewed-by: trofi <trofi@users.noreply.github.com>
