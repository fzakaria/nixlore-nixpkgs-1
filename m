From: "cooperra77" <cooperra77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urh: linux crash on hackrf enumeration
Date: Thu, 04 Sep 2025 22:58:13 +0000
Message-ID: <415548.c3256150956@nixpkgs.nixlore.dev>
In-Reply-To: <415548@nixpkgs.nixlore.dev>
References: <415548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415548#issuecomment-3256150956
X-GitHub-Login: cooperra77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be part of the same issue or a different issue, but on the unstable branch for nixpkgs, urh will not build due to an issue with types in cython while trying to compile support for hackrf.  nix log attached

[urh.log](https://github.com/user-attachments/files/22162269/urh.log)
