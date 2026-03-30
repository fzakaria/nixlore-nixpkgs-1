From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 11:24:10 +0000
Message-ID: <379544.rc3009174753@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3009174753
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -14,6 +14,7 @@
>    range-v3,
>    catch2_3,
>    nasm,
> +  withThunks ? true,

The user-visible name of the feature is called "library forwarding". "Thunks" is legacy terminology dating back to the initial prototype of the feature, but the actual implementation strongly diverged from this.

From personal experience, people not already familiar with FEX will have an easier time understanding "library forwarding" than "thunks" as well. If the latter means anything to them at all, they typically associate it with ELF loading or Mono's JIT, which are of course completely unrelated.
