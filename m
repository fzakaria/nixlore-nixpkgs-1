From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Thu, 04 Jul 2024 20:13:57 +0000
Message-ID: <324614.rc1666041377@nixpkgs.nixlore.dev>
In-Reply-To: <324614.rc1665986248@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.rc1665986248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r1666041377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -0,0 +1,147 @@
> +# Nixpkgs as a Function {#sec-nixpkgs-function}
> +
> +Depending on how you use Nixpkgs, you may interact with it as a [Nix function](https://nix.dev/manual/nix/2.23/language/constructs.html#functions).

Good catch!
I've [changed](https://github.com/NixOS/nixpkgs/compare/de0c0b6823fecca851d11555faa82b30b9e93225..d159fca38deef57f11abef904d6e0960982666e2) it to `latest` and gathered up the remaining URLs.
