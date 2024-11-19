From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: unmark as broken on darwin
Date: Tue, 19 Nov 2024 06:27:56 +0000
Message-ID: <357140.c2484806470@nixpkgs.nixlore.dev>
In-Reply-To: <357140@nixpkgs.nixlore.dev>
References: <357140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357140#issuecomment-2484806470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do confirm that it builds.  I wasn't able to build `diffoscope`, as `fpc` fails to build (at least on that machine; EDIT: [Hydra as well](https://hydra.nixos.org/build/279016651)), but I don't think that blocks this PR in any way.
