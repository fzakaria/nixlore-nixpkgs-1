From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Sun, 06 Oct 2024 15:13:01 +0000
Message-ID: <346018.c2395474535@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2395474535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting back to this I think that

> I think maybe having a few LTS releases is helpful for getting a rough idea of when something broke

is not sufficient for the hardened (i.e. non-mainline) flavour that nobody seems to be really interested to maintain, let alone non-latest/LTS versions.

The python3 thing is somewhat a different situation because requiring an older interpreter is a more common use-cases and RT kernels were just older than our "no more additional flavours"-rule, but there's a clear path of those disappearing.

I haven't read about anybody particularly caring for non-LTS/non-latest hardened kernel. So I think I agree with @emilazy on just killing them. And it might be good to revisit the updater script anyways, I've seen it add commits for kernel minors we removed from nixpkgs already.

Does anybody oppose this proposal? Otherwise I'll file a PR for that soonish.
