From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: fix build
Date: Wed, 08 Nov 2023 09:51:52 +0000
Message-ID: <266224.c1801459327@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224#issuecomment-1801459327
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix run .\#nixpkgs-review pr 266224 -- --print-result

facinating !

`nix run .\#nixpkgs-review pr 266224 -- --print-result` passes for me

logically, I would think it should be
```
nix run .\#nixpkgs-review -- pr 266224 --print-result
```
