From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Wed, 12 Jun 2024 15:19:58 +0000
Message-ID: <319321.c2163309181@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-2163309181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, can you try without --seccomp 19?

But not sure how meaningful it will be. Maybe we will need to look at it
using strace to capture what is written to the file descriptor. I don't
remember the necessary flags, though.

On Wed, 12 Jun 2024, 17:11 Guanran928, ***@***.***> wrote:

> What happens if you run the command in terminal?
>
> image.png (view on web)
> <https://github.com/NixOS/nixpkgs/assets/68757440/25e68122-f4c0-4699-a4dc-2aa5845656d3>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-2163288712>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY6IHLCSGD7ZNW7DWVLZHBQIJAVCNFSM6AAAAABJGKDHBSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCNRTGI4DQNZRGI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
