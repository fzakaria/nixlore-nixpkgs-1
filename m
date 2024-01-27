From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greetd.wlgreet: add required libraries to runpath
Date: Sat, 27 Jan 2024 04:11:05 +0000
Message-ID: <284160.rc1468319642@nixpkgs.nixlore.dev>
In-Reply-To: <284160.patch.148f60fb5050@nixpkgs.nixlore.dev>
References: <284160@nixpkgs.nixlore.dev> <284160.patch.148f60fb5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284160#discussion_r1468319642
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/wlgreet.nix b/pkgs/applications/display-managers/greetd/wlgreet.nix
> @@ -16,6 +18,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-1ugExUtrzqyd9dTlBHcc44UrtEfYrfUryuG79IkTv2Y=";
>  
> +  postFixup = ''

i am not against this solution, but have you tried runtimeDependencies ?

https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook
