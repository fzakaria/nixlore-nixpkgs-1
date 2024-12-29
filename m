From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Sun, 29 Dec 2024 17:07:23 +0000
Message-ID: <368091.c2564784174@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2564784174
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://hydra.nixos.org/eval/1810750?filter=postgresql\_ &ndash; the darwin errors seem different, so I think only [postgresql_14.x86_64-linux](https://hydra.nixos.org/build/282868631) is affected.

I think it would be fine to merge this if conditional, e.g. for version 14 on any platform.  Though it would be nice to better understand when/why this happens.
