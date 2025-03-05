From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea-ultimate: missing libGL.so.1: cannot open shared object file: No such file or directory
Date: Wed, 05 Mar 2025 05:31:49 +0000
Message-ID: <386974.c2699897239@nixpkgs.nixlore.dev>
In-Reply-To: <386974@nixpkgs.nixlore.dev>
References: <386974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386974#issuecomment-2699897239
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloaded binaries often don't work on NixOS by default because of missing `/usr/lib`.

The simplest fix would be to enable `nix-ld`: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-1988645885
