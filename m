From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildHarePackage: init
Date: Mon, 11 Mar 2024 23:25:43 +0000
Message-ID: <294881.c1989631169@nixpkgs.nixlore.dev>
In-Reply-To: <294881@nixpkgs.nixlore.dev>
References: <294881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294881#issuecomment-1989631169
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane, I've created a [hare.hook PR](https://github.com/NixOS/nixpkgs/pull/295155). I've based its implementation on zig's. As of now, I'm unable to cross-compile, but both `HAREFLAGS` and `HARECACHE` are passed correctly both as an environment and as a make variable.
