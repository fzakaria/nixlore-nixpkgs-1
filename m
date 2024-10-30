From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: init at 3.7.0
Date: Wed, 30 Oct 2024 04:25:36 +0000
Message-ID: <295634.c2445815572@nixpkgs.nixlore.dev>
In-Reply-To: <295634@nixpkgs.nixlore.dev>
References: <295634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295634#issuecomment-2445815572
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/pkbdnxbbsxwi9r9y7v8cndkydachrfnx-mieru-3.7.0-go-modules.drv':
>          specified: sha256-u+faZ5KQQB2U8CdksZ4rqqPrOzxnlHOGHL7tAJobJ18=
>             got:    sha256-woQoqYjdv2TZo66IwNkSHzIHFlu9JH8q/RXGyLlnTTc=
> error: 1 dependencies of derivation '/nix/store/waz8kg7ymljxczd981xh9w069w4jc1b7-mieru-3.7.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/shhrp6bcmzh2b2wxkp4dh54m3qgczdwl-review-shell.drv' failed to build
> ```
> 
> Me too

```
nix build .#mieru --rebuild
error: some outputs of '/nix/store/gr54akfl5i3rcmdi3ph9jiz3081wwqih-mieru-3.7.0.drv' are not valid, so checking is not possible
```

oh no
