From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 11:41:36 +0000
Message-ID: <330379.c2255708032@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2255708032
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds exactly like [the issue which started popping up in late March 2024](https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2027773898) and got resolved in `nixos-unstable` by [`7c3815a` (#279789)](https://github.com/NixOS/nixpkgs/pull/279789/commits/7c3815ab71cf6819c0aefb7eba4b4f2be2e85997)
> 
> Can you somehow try to integrating the commit it into your config (building the kernel will take some time) and confirm whether it works?

I'm having trouble with DNS resolution in the chroot when using `nixos-enter` to try and build a new generation, so I can't try this right away. If/when I can sort that out I'll give this a go.
