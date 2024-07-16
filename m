From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 16 Jul 2024 19:03:58 +0000
Message-ID: <327184.rc1679935153@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1679935153
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -372,6 +372,7 @@ in {
>    gnome-xorg = handleTest ./gnome-xorg.nix {};
>    gns3-server = handleTest ./gns3-server.nix {};
>    gnupg = handleTest ./gnupg.nix {};
> +  goatcounter = handleTest ./goatcounter.nix {};

You could also add this test to the goatcounter package, i.e. add `nixosTests.goatcounter` to `goatcounter.passthru.tests`
