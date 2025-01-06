From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt_2: init at 2.1.1
Date: Mon, 06 Jan 2025 02:32:11 +0000
Message-ID: <371053.rc1903517396@nixpkgs.nixlore.dev>
In-Reply-To: <371053.patch.aab8e49e975c@nixpkgs.nixlore.dev>
References: <371053@nixpkgs.nixlore.dev> <371053.patch.aab8e49e975c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371053#discussion_r1903517396
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
> @@ -1,38 +1,60 @@
> [...]
> +  '';
> +
> +  dontNpmPrune = true;
>  
>    passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
>    passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

remove with lib
