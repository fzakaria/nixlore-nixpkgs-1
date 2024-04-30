From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coder: add kylecarbs to maintainers
Date: Tue, 30 Apr 2024 02:37:56 +0000
Message-ID: <307867.rc1584053729@nixpkgs.nixlore.dev>
In-Reply-To: <307867.patch.e307a2e8e2b3@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev> <307867.patch.e307a2e8e2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867#discussion_r1584053729
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coder.nix b/nixos/tests/coder.nix
> @@ -1,8 +1,6 @@
>  import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "coder";
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ shyim ghuntley ];
> -  };
> +  meta = pkgs.coder.meta.maintainers;

it needs to be 'meta.maintainers'.
