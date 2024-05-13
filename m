From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Mon, 13 May 2024 16:36:45 +0000
Message-ID: <310809.c2108167266@nixpkgs.nixlore.dev>
In-Reply-To: <310809@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2108167266
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option could be to add 0.84.0 with it already marked as insecure
which requires the user to override to build. 0.84.0 itself doesn’t seem to
have any specific vulnerabilities except for using older chromium and
nodejs which aren’t getting patched by nwjs. But could these packages using
vulnerable nwjs be exploited and how so?

Just not sure nixpkgs policy regarding this.

On Sun, May 12, 2024 at 15:08 Mikael Fangel ***@***.***>
wrote:

> Okay kinda had the feeling that it just wouldn't be that easy.
>
> But, then we agree that leaving this package as is and fixing/mark the
> packages that may be broken from upgrades of nwjs is the best solution?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2106346536>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BC642ODU72PGQA4CHT6NYFLZB64ZZAVCNFSM6AAAAABHRZ7MJKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCMBWGM2DMNJTGY>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
