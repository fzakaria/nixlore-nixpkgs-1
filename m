From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Wed, 26 Jun 2024 22:56:40 +0000
Message-ID: <317781.rc1655610111@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1638444210@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1638444210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1655610111
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/environment-variable-tools.patch b/pkgs/by-name/li/librandombytes/environment-variable-tools.patch

> We think that link points to the debian package recipe

~~I'm honestly not quite sure, since I don't think debian packages vendor all the source code~~ apparently they do.
Sorry for my confusion. Anyway, djb doesn't do git from what I was told, so we can safely ignore this. Just adding a comment saying upstream doesn't accept patches should be enough here.
