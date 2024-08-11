From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: add patch to fix hydra failure
Date: Sun, 11 Aug 2024 13:33:06 +0000
Message-ID: <333764.c2282763044@nixpkgs.nixlore.dev>
In-Reply-To: <333764@nixpkgs.nixlore.dev>
References: <333764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333764#issuecomment-2282763044
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[*"so if a package works on one machine, it will also work on another."*](https://hydra.nixos.org/build/269169714)

---

At least the error is different. I hate using Hydra as a testing platform like this.

Most of the important builds are working, but end users might find themselves compiling their Xen. We can remove figs entirely, but building the HTML docs is quite nice, and I'm not sure we want to lose that.
