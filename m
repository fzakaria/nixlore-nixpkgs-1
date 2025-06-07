From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: init at 2.5.a21e075.3
Date: Sat, 07 Jun 2025 19:42:41 +0000
Message-ID: <411736.c2952932048@nixpkgs.nixlore.dev>
In-Reply-To: <411736@nixpkgs.nixlore.dev>
References: <411736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2952932048
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you need to patch hiprtew.cc so it can find the library. Once hiprt
is in tree, I'll submit a PR for that

On Sat, Jun 7, 2025, 7:12 PM Mk Safavi ***@***.***> wrote:

> *mksafavi* left a comment (NixOS/nixpkgs#411736)
> <https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2952771551>
>
> Hi @justinkb <https://github.com/justinkb>
> Did you try blender with hip-rt? I built it with hip-rt but it crashes
> when you switch the render engine.
> but I suppose we should discuss this in a separate PR?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2952771551>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABVHKBSEYC2VKALDFU6QOT3CMMPRAVCNFSM6AAAAAB6C5ANAOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDSNJSG43TCNJVGE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
