From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendht: 3.2.0 -> 3.2.0-unstable-2024-11-06
Date: Fri, 17 Jan 2025 03:08:09 +0000
Message-ID: <356718.c2597341419@nixpkgs.nixlore.dev>
In-Reply-To: <356718@nixpkgs.nixlore.dev>
References: <356718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356718#issuecomment-2597341419
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems jami builds on hydra despite using that option:

https://github.com/NixOS/nixpkgs/blob/eb62e6aa39ea67e0b8018ba8ea077efe65807dc8/pkgs/applications/networking/instant-messengers/jami/default.nix#L118-L130

Will that override keep working considering there is now a change of buildinputs?
