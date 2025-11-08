From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Sat, 08 Nov 2025 04:01:37 +0000
Message-ID: <315337.c3505795436@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3505795436
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the _existence_ of `finalAttrs` is buried in a [tiny chapter in the huge Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes), which nobody would even know of were it not for the recent surge of its use. I think there should also be more coverage of this pattern elsewhere in the scattered Nix docs, so that new contributors could be made aware of it before they start contributing.

After PR #234651 introduces `lib.extendMkDerivation`, we are pushing build helpers' adoption to the fixed-point arguments (`finalAttrs: { ... }`). There's [a chapter of Nixpkgs about extending a build helper with `lib.extendMkDerivation`](https://nixos.org/manual/nixpkgs/unstable/#chap-build-helpers-finalAttrs), and I agree with @pluiedev that the documentation is kinda scattered and less discoverable.
