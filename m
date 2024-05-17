From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Fri, 17 May 2024 22:31:58 +0000
Message-ID: <312187.rc1605592581@nixpkgs.nixlore.dev>
In-Reply-To: <312187.rc1603452502@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.rc1603452502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605592581
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,7 +139,7 @@ in
>  
>    ###### implementation
>  
> -  config = {
> +  config = lib.mkIf config.security.shadow.enable {

Done.
