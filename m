From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko: libcurl is not build properly with it
Date: Sun, 01 Jun 2025 11:55:50 +0000
Message-ID: <412915.c2927105857@nixpkgs.nixlore.dev>
In-Reply-To: <412915@nixpkgs.nixlore.dev>
References: <412915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412915#issuecomment-2927105857
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on 96ec055 (`NIXPKGS_ALLOW_INSECURE=1 nix run --impure github:nixos/nixpkgs/96ec055#nheko`).

Do you have a `~/.curlrc`?
