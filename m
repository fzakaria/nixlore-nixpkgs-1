From: "butterthebuddha" <butterthebuddha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.26 -> 2.11.30
Date: Wed, 05 Feb 2025 14:04:39 +0000
Message-ID: <379601.c2636943442@nixpkgs.nixlore.dev>
In-Reply-To: <379601@nixpkgs.nixlore.dev>
References: <379601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379601#issuecomment-2636943442
X-GitHub-Login: butterthebuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks folks, I’ll take a look in a few and update the PR!

On Wed, Feb 5, 2025, at 9:03 AM, DontEatOreo wrote:
> Basically, what @Defelo <https://github.com/Defelo>
>
> But What I usually do is just run `APP=stats; nix-shell --pure
> ./maintainers/scripts/update.nix --argstr package "$APP"`. This will
> update the version and hash for you, and you can just rebase the commit
> to include the diff and changelog links
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/379601#issuecomment-2636940089>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABII3LTDWIFIAXKV2NKNZXD2OIK33AVCNFSM6AAAAABWQ72FBSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMMZWHE2DAMBYHE>.
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>

--
-Ani (he/him)
