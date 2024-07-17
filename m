From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Wed, 17 Jul 2024 06:18:38 +0000
Message-ID: <327184.rc1680470450@nixpkgs.nixlore.dev>
In-Reply-To: <327184.rc1679935153@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.rc1679935153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1680470450
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -372,6 +372,7 @@ in {
>    gnome-xorg = handleTest ./gnome-xorg.nix {};
>    gns3-server = handleTest ./gns3-server.nix {};
>    gnupg = handleTest ./gnupg.nix {};
> +  goatcounter = handleTest ./goatcounter.nix {};

done
