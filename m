From: "YooLc" <YooLc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] termius: 8.12.9 -> 9.3.2, add update script, and fix icon problem
Date: Fri, 16 Aug 2024 05:43:41 +0000
Message-ID: <334424.c2292851629@nixpkgs.nixlore.dev>
In-Reply-To: <334424@nixpkgs.nixlore.dev>
References: <334424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334424#issuecomment-2292851629
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Termius 9.3.2 was released, a bug in UI of SFTP page got fixed
`nix-shell maintainers/scripts/update.nix --argstr package termius` and rebuild works fine again.

`nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` result:

1 package updated:
termius (8.12.9 → 9.3.2)

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- termius
