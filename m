From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Fri, 03 May 2024 14:50:20 +0000
Message-ID: <286140.rc1589315006@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1588534512@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1588534512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1589315006
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -604,6 +604,7 @@ in {
>    networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
>    networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
>    networking.networkmanager = handleTest ./networking/networkmanager.nix {};
> +  networking.machineid = handleTest ./networking/machineid.nix {};

Fixed it it. I moved it outside the folder, and now it just matches the other networking test in the main test folder. Should be fine :)
