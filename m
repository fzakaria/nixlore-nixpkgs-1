From: "tiecia" <tiecia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Don't search for config when using list-generations
Date: Mon, 08 Apr 2024 05:20:55 +0000
Message-ID: <302267.c2041885468@nixpkgs.nixlore.dev>
In-Reply-To: <302267@nixpkgs.nixlore.dev>
References: <302267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302267#issuecomment-2041885468
X-GitHub-Login: tiecia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround is to symlink your flake to /etc/nixos or to supply flake flag with path to your flake.

Supplying the flake with a flag works for me. Did not try the symlink.
