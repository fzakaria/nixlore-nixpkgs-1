From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages: update documentation
Date: Mon, 04 Nov 2024 18:49:21 +0000
Message-ID: <352767.rc1828224649@nixpkgs.nixlore.dev>
In-Reply-To: <352767.patch.e24979080871@nixpkgs.nixlore.dev>
References: <352767@nixpkgs.nixlore.dev> <352767.patch.e24979080871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352767#discussion_r1828224649
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md

This doc file is under the [Packages](https://nixos.org/manual/nixpkgs/unstable/#chap-packages) chapter, which has this description:
> This chapter contains information about how to use and maintain the Nix expressions for a number of specific packages, such as the Linux kernel or X.org.

I do not think this is the right place for docs about maintaining elisp package set.

I still prefer https://nixos.org/manual/nixpkgs/unstable/#chap-language-support as I [mentioned](https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1816296104) before.

---

Since it is a draft PR, I will unsubscribe it to avoid notifications about pushed commits.  Feel free to mention(@) me if needed.
