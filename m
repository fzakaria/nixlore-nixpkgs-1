From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Tue, 26 Mar 2024 14:56:41 +0000
Message-ID: <298680.rc1539425126@nixpkgs.nixlore.dev>
In-Reply-To: <298680.patch.7b687a59cd8e@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.patch.7b687a59cd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1539425126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1379,7 +1378,7 @@ runTests {
>          there
>          test'';
>      };
> -    expected = rec {
> +    expected = {

Changes like these should be at least in a separate commit
