From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Mon, 27 Nov 2023 22:18:33 +0000
Message-ID: <269345.c1828715982@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1828715982
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to ask you all to refrain from commenting under this pull request, unless you have performed some basic information collection:

- **nixpkgs revision**
- **what application you started**
- **how the problem manifests: graphical glitches? low framerates?**
- any logs when you start the application from the command line?
- environment (X11/Wayland, gpu driver in use)

Basically, follow standard issue reporting etiquette.
Otherwise your comment is **useless**, we can not help you with "doesn't work", and a pull request comments are not a user forum.

27 Nov 2023 22:22:33 fuggy ***@***.***>:

> 
> I'm on nixos-unstable and for me, beeper, element and slack (all electron apps) are still not rendering correctly. I guess their packages have to be updated? 🤔
> 
> I know for at least Element it should be fixed now. Can you try deleting *~/.config/*/GPUCache* to see if it's just a manifestation of #244742[https://github.com/NixOS/nixpkgs/issues/244742]?
> 
> Didn't fix it in my case
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1828637215], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZKOU6IJ73N5CPNE56LYGUABRAVCNFSM6AAAAAA7XA7AZOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTQMRYGYZTOMRRGU].
> You are receiving this because you modified the open/close state.
> [Tracking image][https://github.com/notifications/beacon/AURNSZOLEWPOOM6BDZDNJATYGUABRA5CNFSM6AAAAAA7XA7AZOWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTTM73FB6.gif]
>
