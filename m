From: "cotswold66" <cotswold66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome desktop takes a long time to open after GDM login
Date: Fri, 08 Dec 2023 14:47:51 +0000
Message-ID: <272909.c1847310478@nixpkgs.nixlore.dev>
In-Reply-To: <272909@nixpkgs.nixlore.dev>
References: <272909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272909#issuecomment-1847310478
X-GitHub-Login: cotswold66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi

Although I applied the patch to libblockdev 3.0.3, I believe it should also
be applied to 3.0.4. At least, they did in the archlinux repos.

Thanks.
--
John Lord
Tel: +1 512 550 4917

On Fri, Dec 8, 2023 at 8:29 AM Adrian Pistol ***@***.***>
wrote:

> Hm. This sucks.
>
> I'll fix it.
>
>    - Apply patch to libnvme and backport to 23.11.
>    - Backport libblockdev 3.0.4 to 23.11
>
> I'll keep you updated.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/272909#issuecomment-1847279238>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ALTNBCWTCNCFJHSJ3AFUCH3YIMP5TAVCNFSM6AAAAABAMVYXY2VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTQNBXGI3TSMRTHA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
