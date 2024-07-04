From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Thu, 04 Jul 2024 11:42:33 +0000
Message-ID: <324361.c2208760580@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#issuecomment-2208760580
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This partially reverts commits […] [1de0e97](https://github.com/NixOS/nixpkgs/commit/1de0e97b3721f5361c738d13308123e02f563515)
> 
> Would not the second commit be re-applied rather than reverted?

Oh, I meant in the sense of reverting to running the tests (which turned out to require `doCheck = true;`).
