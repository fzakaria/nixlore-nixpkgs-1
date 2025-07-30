From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: "http://127.0.0.1:43799/completion": EOF
Date: Wed, 30 Jul 2025 15:30:51 +0000
Message-ID: <420687.c3136847144@nixpkgs.nixlore.dev>
In-Reply-To: <420687@nixpkgs.nixlore.dev>
References: <420687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3136847144
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to make time this weekend to see if the fix works.

On Fri, Jul 18, 2025 at 7:26 AM Savchenko Dmitriy ***@***.***>
wrote:

> *agvantibo-again* left a comment (NixOS/nixpkgs#420687)
> <https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3089664147>
>
> Update: this might be a case of #421775
> <https://github.com/NixOS/nixpkgs/issues/421775> — @nPrevail
> <https://github.com/nPrevail> could you please check if the proposed fix
> works? Just be sure to swap out the CUDA_ARCHITECTURE with a
> non-period-delimited version of the Compute Capability of your GPU as per
> one of these tables: https://developer.nvidia.com/cuda-legacy-gpus or
> https://developer.nvidia.com/cuda-gpus
>
> You attached only the last 1000 lines of the log, which unfortunately
> doesn't contain the top messages outputted by CUDA, so I cannot diagnose if
> your issue is the same as mine, but I've managed to mitigate it.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3089664147>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ANYETW6FXNRGDD3SVM7YOCL3JD72VAVCNFSM6AAAAACAKNVOL6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTAOBZGY3DIMJUG4>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>

--
Nelson "nPrevail" Nailat
(224) 36N-PREV
(224) 366-7738
www.nprevail.bandcamp.com
www.mixcloud.com/hasi_la_pheeque

"You got to have vision."
