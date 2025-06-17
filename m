From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: arguments cannot be passed to compositor binaries
Date: Tue, 17 Jun 2025 17:03:04 +0000
Message-ID: <417468.c2981138805@nixpkgs.nixlore.dev>
In-Reply-To: <417468@nixpkgs.nixlore.dev>
References: <417468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2981138805
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried doing that, but a rebuild says that it accepts only absolute path.
Nothing weird. I wonder why that error would show, since '--session'
(without the intermediate '--' ) was accepted by the type check.

On Tue, 17 Jun, 2025, 10:05 pm Kai Norman Clasen, ***@***.***>
wrote:

> *kai-tub* left a comment (NixOS/nixpkgs#417468)
> <https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2981049035>
>
> I mean @rachitve6h2g <https://github.com/rachitve6h2g>, you have found
> the underlying issue.
> Personally, I don't think that you should "abuse" binPath to include
> options, but if you are already doing it, you could prefix your command
> with -- to solve your issue.
> We *could* prefix -- before binPath but that is kinda overloading the
> variable.
> Maybe we want to add an explicit binOptions or similar as well?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2981049035>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BFDOKHPNIWMDJRIITSD4KJT3EA7VVAVCNFSM6AAAAAB7PM42BWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDSOBRGA2DSMBTGU>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
