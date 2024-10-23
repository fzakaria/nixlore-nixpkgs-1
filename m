From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal with podman
Date: Wed, 23 Oct 2024 14:53:07 +0000
Message-ID: <349800.c2432501283@nixpkgs.nixlore.dev>
In-Reply-To: <349800@nixpkgs.nixlore.dev>
References: <349800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349800#issuecomment-2432501283
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried comparing `lsmod` out and tried to `modprobe` some related things:
- xt_mark
- xt_comment
- xt_multiport
- xt_connmark
- iptable_nat
- xt_policy

But nothing enabled running the `ip6tables` command successfully.
