From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dependent-sum-template: build with ghc 9.10
Date: Sun, 10 Nov 2024 21:26:35 +0000
Message-ID: <355052.rc1835785644@nixpkgs.nixlore.dev>
In-Reply-To: <355052.patch.0295dd76598e@nixpkgs.nixlore.dev>
References: <355052@nixpkgs.nixlore.dev> <355052.patch.0295dd76598e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355052#discussion_r1835785644
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -103,6 +103,7 @@ self: super: {
>    base64 = doJailbreak super.base64; # base <4.20
>    commutative-semigroups = doJailbreak super.commutative-semigroups; # base <4.20
>    dejafu = doJailbreak super.dejafu; # containers <0.7
> +  dependent-sum-template = doJailbreak super.dependent-sum-template_0_2_0_1; # template-haskell < 2.22

```suggestion
  dependent-sum-template = doJailbreak self.dependent-sum-template_0_2_0_1; # template-haskell < 2.22
```
