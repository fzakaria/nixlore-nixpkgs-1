From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.mirrorFunctionArgs: init
Date: Tue, 07 Nov 2023 01:24:26 +0000
Message-ID: <265710.rc1384232397@nixpkgs.nixlore.dev>
In-Reply-To: <265710.rc1384161862@nixpkgs.nixlore.dev>
References: <265710@nixpkgs.nixlore.dev> <265710.rc1384161862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265710#discussion_r1384232397
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -448,6 +448,39 @@ rec {
> [...]
> +       => { }
> +       addab1' = lib.copyFunctionArgs addab addab1
> +       addab1' { a = 2; b = 4; }
> +       => 7
> +       lib.functionArgs addab1'
> +       => { a = false; b = false; }
> +   */
> +  copyFunctionArgs =

Cool! I like the new name.
