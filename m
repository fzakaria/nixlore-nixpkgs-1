From: "xtofalex" <xtofalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 15:52:51 +0000
Message-ID: <337288.c2312939377@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312939377
X-GitHub-Login: xtofalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks !
Will fix it.
I’m cleaning also some missing usage of GnuInstallDirs variables.

> Le 27 août 2024 à 17:47, Fedi Jamoussi ***@***.***> a écrit :
>
>
> Can confirm that with an rpath of CMAKE_INSTALL_FULL_LIBDIR, the package successfully compiles for Linux and MacOS:
>
> x86_64-linux <https://github.com/eljamm/nix-rust-debug-info/actions/runs/10581411632/job/29318613168>
> x86_64-darwin <https://github.com/eljamm/nix-rust-debug-info/actions/runs/10581411632/job/29318613535>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312925870>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AA3XTEIVCKM2S6LU4G2MMW3ZTSNQ7AVCNFSM6AAAAABNCVTZYKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGMJSHEZDKOBXGA>.
> You are receiving this because you were mentioned.
>
