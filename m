From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Thu, 03 Oct 2024 11:38:07 +0000
Message-ID: <346018.c2391201937@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2391201937
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kernel flavours should really only be provided for the latest and/or lts branches

I don't mind for releases from the mainline kernel: these haven't caused too much trouble IIRC, so I'm indifferent on that one.

> I think maybe having a few LTS releases is helpful for getting a rough idea of when something broke

I agree for mainline, but I mean, the hardened 5.4 has been broken for a while and so far nobody cared (and I have the impression that nobody from the kernel team is currently willing to do that - which is totally OK!).
