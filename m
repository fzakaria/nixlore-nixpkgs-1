From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 14:11:49 +0000
Message-ID: <348238.rc1798363194@nixpkgs.nixlore.dev>
In-Reply-To: <348238.rc1798347224@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev> <348238.rc1798347224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#discussion_r1798363194
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -139,7 +139,7 @@ let
>  
>  in
>  
> -runTests {
> +runTests ({

Not redundant.
