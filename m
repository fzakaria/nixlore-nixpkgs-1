From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipes: 20180930 -> 20240317
Date: Fri, 05 Apr 2024 22:07:29 +0000
Message-ID: <300456.c2040692117@nixpkgs.nixlore.dev>
In-Reply-To: <300456@nixpkgs.nixlore.dev>
References: <300456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300456#issuecomment-2040692117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Result of `nixpkgs-review pr 300456` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- snipes

I can't find a single darwin build of this on hydra, can you remove it from meta.platforms or mark it broken on darwin?
