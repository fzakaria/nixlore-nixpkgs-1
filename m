From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build anything from nixos-unstable if 'src' is a directory
Date: Sat, 06 Apr 2024 12:21:52 +0000
Message-ID: <302046.c2041068018@nixpkgs.nixlore.dev>
In-Reply-To: <302046@nixpkgs.nixlore.dev>
References: <302046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302046#issuecomment-2041068018
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibc` probably slightly changed the syscalls it uses and now exposes some artifact of `nix` sandbox where seccomp filters are applied.
