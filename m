From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Pycharm Community version mismatch
Date: Sun, 03 Nov 2024 19:10:39 +0000
Message-ID: <304755.c2453544679@nixpkgs.nixlore.dev>
In-Reply-To: <304755@nixpkgs.nixlore.dev>
References: <304755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304755#issuecomment-2453544679
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I am also affected. 

symlink of idea-community points to a directory named with the latest version from nixos-unstable.
But what actually launches is the version from nixos-stable.

-bin installs the latest version from the correct channel.
