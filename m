From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Sat, 07 Sep 2024 16:19:15 +0000
Message-ID: <340265.c2335783447@nixpkgs.nixlore.dev>
In-Reply-To: <340265@nixpkgs.nixlore.dev>
References: <340265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340265#issuecomment-2335783447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However looking further at the stdenv implementation, this can be also fixed after merging the bootstrap tools. The bootstrap toolchain itself seems to be functional otherwise.
