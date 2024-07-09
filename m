From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-desktop-2024-6.4
Date: Tue, 09 Jul 2024 12:41:42 +0000
Message-ID: <325742.c2217599148@nixpkgs.nixlore.dev>
In-Reply-To: <325742@nixpkgs.nixlore.dev>
References: <325742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325742#issuecomment-2217599148
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this, but failed with a different error

Are you sure you are trying to build it with the latest nixpkgs? I managed to build & run bitwarden 2024.6.4

log hooks stuff appeared recently https://github.com/NixOS/nixpkgs/pull/310387, function [exists](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L59)
