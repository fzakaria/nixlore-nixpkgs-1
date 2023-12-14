From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: add `zerocallusedregs` hardening flag, add `pkgsExtraHardening` package set
Date: Thu, 14 Dec 2023 19:54:17 +0000
Message-ID: <274089.c1856490828@nixpkgs.nixlore.dev>
In-Reply-To: <274089@nixpkgs.nixlore.dev>
References: <274089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274089#issuecomment-1856490828
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the new package scope gets built by Hydra?

Nope.

> What is the code size consequence on enabling those mitigations on a NixOS system? (Can we compare it?)

Good question. Find out. (Would be good for more people than just me to have tried this...)

But seeing as this looks destined for being enabled by default in the kernel (at some point), I would have expected to hear more noise about it if there were a significant impact.

This is just the first of several new hardening flags I want to introduce in this release cycle, but am going to try and concentrate on one at a time.
