From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 19 Mar 2025 14:56:23 +0000
Message-ID: <361461.c2736948235@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2736948235
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `bcachefs-tools` can be easily acquired with `nix-shell -p bcachefs-tools`.

This requires an internet connection, which is not always easy to achieve in the installer — you might need special firmware, for example.  Given that one important use of the installer image is as a rescue system, I think it makes sense for it to have the tools required to access filesystems that are relatively likely to be used on a NixOS system.  I don't think it needs to go out of its way to support installing to bcachefs filesystems, but I support the tools being included by default.
