From: "Person1873" <Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 08:53:36 +0000
Message-ID: <354700.c2466131376@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#issuecomment-2466131376
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It relies on another package to be built with that patch.
This package will build fine as is. However it's partner package dwl needs to be built with the IPC patch.

9 Nov 2024 7:51:13 pm Felix ***@***.***>:

> 
> ***@***.**** commented on this pull request.
> 
> ----------------------------------------
> 
> In pkgs/by-name/dw/dwlmsg/README.md[https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835319420]:
> 
>> @@ -0,0 +1,16 @@
> +This package depends on DWL being built with the IPC patch found at https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch
> 
> if this package does not build without patch shouldn't this be part of the package.nix
> 
> see: pkgs/applications/audio/jackmix/default.nix as example or grep for fetchpatch for more examples
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/354700#pullrequestreview-2425269617], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AUY3ILPDTRQ2Z34ZBYJXL7DZ7XEIBAVCNFSM6AAAAABRO3ZDCGVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDIMRVGI3DSNRRG4].
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/AUY3ILOWUBLGSOJVRFH6STDZ7XEIBA5CNFSM6AAAAABRO3ZDCGWGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTUQR2WXC.gif]
>
