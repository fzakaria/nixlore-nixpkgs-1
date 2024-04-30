From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coder: add kylecarbs to maintainers
Date: Tue, 30 Apr 2024 01:57:49 +0000
Message-ID: <307867.rc1584029058@nixpkgs.nixlore.dev>
In-Reply-To: <307867.rc1584026254@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev> <307867.rc1584026254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867#discussion_r1584029058
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coder.nix b/nixos/tests/coder.nix
> @@ -1,7 +1,7 @@
>  import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "coder";
>    meta = with pkgs.lib.maintainers; {
> -    maintainers = [ shyim ghuntley ];
> +    maintainers = [ ghuntley kylecarbs shyim ];
>    };

I said `with` but English is not my native language.
In case, you can word it better, feel free. I wondered if I should have used `to` there.
Likely we should be consistent. As `to` was used to the other commit message.
The (initial) key point there was the category being `nixos/tests/coder:`.
