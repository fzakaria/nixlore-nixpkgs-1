From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 20:10:45 +0000
Message-ID: <282401.c1902747509@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#issuecomment-1902747509
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I named the required system feature `hvf` instead of `apple-virt`

I don't see this in the code.

[`apple-virt`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=apple-virt#conf-system-features) is autodetected by Nix 2.19 and should have been backported to 2.18, but that hasn't been released yet.

I've chosen this name because the detection appears to be avf/hvf agnostic.
- See https://github.com/NixOS/nix/pull/9187#issue-1952484105
