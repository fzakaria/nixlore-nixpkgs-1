From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 16:13:06 +0000
Message-ID: <283248.c1906403586@nixpkgs.nixlore.dev>
In-Reply-To: <283248@nixpkgs.nixlore.dev>
References: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248#issuecomment-1906403586
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell uses stdenv which pulls the default gcc.  That's never changed in the history.
