From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx{11,17,19,20,21,22}: fix build when withWebKit is enabled
Date: Thu, 09 May 2024 16:41:41 +0000
Message-ID: <300573.c2103023317@nixpkgs.nixlore.dev>
In-Reply-To: <300573@nixpkgs.nixlore.dev>
References: <300573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300573#issuecomment-2103023317
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, and there is no cache...

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L32087-L32090

This package is not doing what I said. It needs to be something like this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L29946-L29951
