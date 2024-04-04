From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve "enable" descriptions
Date: Thu, 04 Apr 2024 17:33:16 +0000
Message-ID: <301325.rc1552134765@nixpkgs.nixlore.dev>
In-Reply-To: <301325.rc1550632138@nixpkgs.nixlore.dev>
References: <301325@nixpkgs.nixlore.dev> <301325.rc1550632138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301325#discussion_r1552134765
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -11,7 +11,7 @@ in
>    options.programs.regreet = {
>      enable = lib.mkEnableOption null // {
>        description = lib.mdDoc ''
> -        Enable ReGreet, a clean and customizable greeter for greetd.
> +        ReGreet, a clean and customizable greeter for greetd.

Fixed, thanks!
