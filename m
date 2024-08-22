From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libwebp: build with cmake
Date: Thu, 22 Aug 2024 06:15:55 +0000
Message-ID: <335702.c2303867068@nixpkgs.nixlore.dev>
In-Reply-To: <335702@nixpkgs.nixlore.dev>
References: <335702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335702#issuecomment-2303867068
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Could you try removing the workaround in ladybird?

https://github.com/NixOS/nixpkgs/blob/6c31eb9b990446880000e3297f69f4fdee5b69d7/pkgs/applications/networking/browsers/ladybird/default.nix#L78-L85

Also I think this needs to target staging
