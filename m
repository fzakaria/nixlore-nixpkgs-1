From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build on Darwin
Date: Sun, 09 Jun 2024 13:47:51 +0000
Message-ID: <317928.c2156613940@nixpkgs.nixlore.dev>
In-Reply-To: <317928@nixpkgs.nixlore.dev>
References: <317928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317928#issuecomment-2156613940
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And on x86_64-darwin libGLU is somehow broken:
https://hydra.nixos.org/build/262486409
EDIT: fixed by PR #318931

This all is like... needing a separate maintainer team or something.
