From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sat, 22 Feb 2025 11:18:27 +0000
Message-ID: <288644.c2676153349@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2676153349
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently PR ( https://github.com/NixOS/nixpkgs/pull/383757 ) on
its way that'll likely fix that :) It also removes the ugly cargo mess from
the package.

On Sat, 22 Feb 2025, 13:05 Martin Schwaighofer, ***@***.***>
wrote:

> It looks like Looks like hydra basically only sucessfully built zluda
> once after it was merged, and has been broken ever since
> <https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zluda.x86_64-linux/all?page=2>
> .
>
> Not sure what the proper way to handle this is, but I'm guessing I should
> probably open a PR to mark this as broken right?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2676148810>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAC3JOXVJQGQW6BTIU6OKQT2RBKWXAVCNFSM6AAAAABDHC6XXGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNZWGE2DQOBRGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
> [image: mschwaig]*mschwaig* left a comment (NixOS/nixpkgs#288644)
> <https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2676148810>
>
> It looks like Looks like hydra basically only sucessfully built zluda
> once after it was merged, and has been broken ever since
> <https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zluda.x86_64-linux/all?page=2>
> .
>
> Not sure what the proper way to handle this is, but I'm guessing I should
> probably open a PR to mark this as broken right?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2676148810>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAC3JOXVJQGQW6BTIU6OKQT2RBKWXAVCNFSM6AAAAABDHC6XXGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNZWGE2DQOBRGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
