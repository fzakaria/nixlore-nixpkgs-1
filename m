From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OVMF: remove invalid `assert` on SMM
Date: Fri, 01 Mar 2024 21:13:53 +0000
Message-ID: <292636.c1973926548@nixpkgs.nixlore.dev>
In-Reply-To: <292636@nixpkgs.nixlore.dev>
References: <292636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292636#issuecomment-1973926548
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, the test is wrong. :).

Le ven. 1 mars 2024, 22:13, Adam C. Stephens ***@***.***> a
écrit :

> Is failing on aarch64
>
> machine: must succeed: sbctl sign /boot/EFI/systemd/systemd-bootx64.efi
> machine # /boot/EFI/systemd/systemd-bootx64.efi does not exist
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/292636#issuecomment-1973925327>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRAA6GTU4ZTLVHJUMELYWDVNZAVCNFSM6AAAAABECH7JASVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNZTHEZDKMZSG4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
