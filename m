From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix loading of project-specific .Rprofile
Date: Sat, 15 Feb 2025 22:11:29 +0000
Message-ID: <382071.c2661125181@nixpkgs.nixlore.dev>
In-Reply-To: <382071@nixpkgs.nixlore.dev>
References: <382071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382071#issuecomment-2661125181
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that rserverWrapper didn't read the project specific one on my
setup. Regular rstudioWrapper did. That doesn't mean that server wrapper is
broken. It read the user specific one, which is already an improvement

Bruno Rodrigues ***@***.***> ezt írta (időpont: 2025. febr.
15., Szo 21:14):

> However, with rstudioServerWrapper, I always got the user .Rprofile, and
> never the local one.
>
> what do you mean by "local" one? the project specific one? I'm not sure I
> understand if the suggested fix in this PR breaks the R server wrapper?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/382071#issuecomment-2661085393>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB6X6ONJVVVURDUQRAIBQNT2P6N37AVCNFSM6AAAAABXEZEIUGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNRRGA4DKMZZGM>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
> [image: b-rodrigues]*b-rodrigues* left a comment (NixOS/nixpkgs#382071)
> <https://github.com/NixOS/nixpkgs/pull/382071#issuecomment-2661085393>
>
> However, with rstudioServerWrapper, I always got the user .Rprofile, and
> never the local one.
>
> what do you mean by "local" one? the project specific one? I'm not sure I
> understand if the suggested fix in this PR breaks the R server wrapper?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/382071#issuecomment-2661085393>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB6X6ONJVVVURDUQRAIBQNT2P6N37AVCNFSM6AAAAABXEZEIUGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNRRGA4DKMZZGM>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
