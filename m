From: "Nabile-Rahmani" <Nabile-Rahmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sun, 06 Oct 2024 00:47:27 +0000
Message-ID: <345758.c2395243509@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395243509
X-GitHub-Login: Nabile-Rahmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon me for bringing this up, but I find it really puzzling that the first reaction to stable software getting orphaned is to remove it from a distribution, rather than mirroring it and tending to it as our maintainers are willing to do.

Has the software industry at large conditioned people to think that if you look away for a mere second, software will inevitably bit rot ?

Most software I ever wrote can be rebuilt and run without modification years after the fact (maybe less so for moving targets like Blender addons or the web ecosystem, which I'm picky about).

Technologies like .NET, SDL, Rust, the Linux kernel, or Wine (90s SDKs are still alive and kicking) care deeply about backwards compatibility. Even a standard HTML5 website can work just fine on a Dreamcast if you do the right thing and progressively enhance it.

This results in timeless, predictable software, and happy developers and maintainers.

Conversely, eagerly removing a perfectly working package *contributes* to said churn as all users relying on it would be startled as soon as they upgrade NixOS and be forced to needlessly fix their configuration, either removing it or looking for an out-of-tree replacement, with all the inconveniences that comes with that (no binary caching, etc.).

It doesn't sound like a good time for anyone involved, so why do it ?

It made me wonder if I would've lost access to this software had I not stumbled on the news in time.
