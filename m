From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.18 -> 2.22
Date: Thu, 30 May 2024 17:03:04 +0000
Message-ID: <315262.c2140283787@nixpkgs.nixlore.dev>
In-Reply-To: <315262@nixpkgs.nixlore.dev>
References: <315262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2140283787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix.passthru.tests` should also be extended by the suspect jobs, I think?  (`nixosTests.misc` and `devenv` were mentioned here, but I haven't been following this stuff closely)

EDIT: oops, I apparently missed this already mentioned 😡
