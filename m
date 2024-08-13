From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 13 Aug 2024 13:35:20 +0000
Message-ID: <330917.c2286271921@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2286271921
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the principle of not having Nixpkgs full of forks of the same thing applies

Forgive me, but this is the first time I've ever seen this principle mentioned before. Do you have a link where this was settled? I find it hard to see a rationale for rejecting forks if they are well-maintained and provide features that are distinct from the upstream project.


As for the vendor kernel part of the comment: This is not a vendor kernel. A vendor kernel is a kernel fork that adds support for specific hardware. Vendor kernels *do* have a better home in nixos-hardware, and that comment is trying to say exactly that: such kernels belong in nixos-hardware. This, being hardware independent, is not a vendor kernel, and so does not belong in nixos-hardware. And that statement is not saying that we can't have forks of the same project.

> Please no more downstream kernels

Again: Why?

> the benefits are so often placebo, while the maintainence effort is more concrete.

https://youtu.be/vbs4zj79tfo
