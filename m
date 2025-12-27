From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stirling-pdf: failed convert doc to pdf
Date: Sat, 27 Dec 2025 20:12:25 +0000
Message-ID: <408713.c3694197814@nixpkgs.nixlore.dev>
In-Reply-To: <408713@nixpkgs.nixlore.dev>
References: <408713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408713#issuecomment-3694197814
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey [@pyrox0](https://github.com/pyrox0) ! First of all, thank you for your work around Gotenberg! 🙂 May I ask a couple of questions of you:
> 
>     1. Could you expand upon this comment? Perhaps there's something that could be discussed upstream to improve it?
> 
> 
> > especially when they have constant breaking changes in semver-compatible versions.
> 
>     2. Might you know if another Nix maintainer has taken your mantle around Gotenberg? And if not, what are the steps necessary to become one? (ie. I don't believe it is as simple as replicating that last PR).
> 
> 
> Thank you kindly!

1: In the 8.13.0 release, they deprecated the `--pdfengines-engines` flag, which was previously used in the module, and in their deprecation they made it error out on launch, so I was required to immediately migrate the configuration, which was frustrating and also a lot of work.

2: No one to my knowledge has taken it over. You are welcome to do it, just add yourself as a maintainer to the appropriate modules. It would be as simple as taking my changes from #464667 related to removing myself from the maintainers, and adding yourself instead.
