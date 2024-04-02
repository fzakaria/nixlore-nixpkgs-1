From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.56.1 -> 0.57.0
Date: Tue, 02 Apr 2024 09:26:03 +0000
Message-ID: <300910.rc1547486693@nixpkgs.nixlore.dev>
In-Reply-To: <300910.patch.0b8d5f321903@nixpkgs.nixlore.dev>
References: <300910@nixpkgs.nixlore.dev> <300910.patch.0b8d5f321903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300910#discussion_r1547486693
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -17,20 +17,17 @@ in
> [...]
>      owner = "wilfred";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-XQzsLowHtgXIKfUWx1Sj1D0F8scb7fNp33Cwfh5XvJI=";
> +    hash = "sha256-APWwLf1Qw3h8U7sYQAq8IeQAgMW78An3VYSggZPMsfQ=";
>    };
>  
>    cargoLock = {

why not change to `vendorHash` ?
