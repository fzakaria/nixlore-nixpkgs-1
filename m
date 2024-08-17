From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update s390x-unknown-linux-gnu bootstrap-files
Date: Sat, 17 Aug 2024 20:01:06 +0000
Message-ID: <334334.c2294961373@nixpkgs.nixlore.dev>
In-Reply-To: <334334@nixpkgs.nixlore.dev>
References: <334334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334334#issuecomment-2294961373
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirm file hashes have the same values when I run `$ ./maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=s390x-unknown-linux-gnu` locally.
> 
> /cc @lovesegfault who can upload binaries. Currently s390 binaries are not uploaded to `tarballs.nixos.org` at all as we found out in #332462.

Technically (as an NixOS infra member), I can now also upload to this bucket, but I will ask what the policy regarding this is.
