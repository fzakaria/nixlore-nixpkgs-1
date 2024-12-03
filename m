From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:41:23 +0000
Message-ID: <335647.rc1867657398@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867657398
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -50,53 +48,53 @@ in
> [...]
> -          # Allow any member of group `bar` to run `/home/baz/cmd1.sh` as user
> +          # Allow lib.any member of group `bar` to run `/home/baz/cmd1.sh` as user
>            # `foo` with argument `hello-doas`.
>            { groups = [ "bar" ]; runAs = "foo";
>              cmd = "/home/baz/cmd1.sh"; args = [ "hello-doas" ]; }
>  
> -          # Allow any member of group `bar` to run `/home/baz/cmd2.sh` as user
> +          # Allow lib.any member of group `bar` to run `/home/baz/cmd2.sh` as user

revert
