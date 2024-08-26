From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable flag `--enable-versioned-symbols`
Date: Mon, 26 Aug 2024 11:22:36 +0000
Message-ID: <336712.c2309970238@nixpkgs.nixlore.dev>
In-Reply-To: <336712@nixpkgs.nixlore.dev>
References: <336712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336712#issuecomment-2309970238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `curl` successfully on all four main platforms:
```
gaetan in 🌐 chamaeleon in ~ took 17s 
❯ nom build github:drupol/nixpkgs/curl-enable-versioned-symbols#curl --print-out-paths --system x86_64-linux
Finished at 13:21:45 after 0s
/nix/store/bch40p5kc610fj1mynil19d5yv2mhc5x-curl-8.9.1-bin
/nix/store/qw4xr052bmsvazmd7i44pjkhfbzgl551-curl-8.9.1-man

gaetan in 🌐 chamaeleon in ~ 
❯ nom build github:drupol/nixpkgs/curl-enable-versioned-symbols#curl --print-out-paths --system aarch64-linux
Finished at 13:21:48 after 0s
/nix/store/rvfhlmwg9p5ddlrn948xx8wiz1wnyrny-curl-8.9.1-bin
/nix/store/2fqrycgvyz2s73jh7w61j5adfndvj6p4-curl-8.9.1-man

gaetan in 🌐 chamaeleon in ~ 
❯ nom build github:drupol/nixpkgs/curl-enable-versioned-symbols#curl --print-out-paths --system x86_64-darwin
Finished at 13:21:55 after 0s
/nix/store/yccam36chy2pfclxh4ipcilqg3zpvala-curl-8.9.1-bin
/nix/store/li3zyg1a2na37g6ig4ya8xnygkmi00gb-curl-8.9.1-man

gaetan in 🌐 chamaeleon in ~ 
❯ nom build github:drupol/nixpkgs/curl-enable-versioned-symbols#curl --print-out-paths --system aarch64-darwin
Finished at 13:21:59 after 0s
/nix/store/5yhg9pkkbqpg9kfb8jsvbvwjkvhbyg2g-curl-8.9.1-bin
/nix/store/gijqyja89cd7gvpxmfb9m1h92qdmfmy7-curl-8.9.1-man
```
