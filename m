From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Wed, 29 Nov 2023 20:20:42 +0000
Message-ID: <267240.rc1409822736@nixpkgs.nixlore.dev>
In-Reply-To: <267240.rc1409620898@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev> <267240.rc1409620898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#discussion_r1409822736
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -330,6 +330,8 @@ with pkgs;
>  
>    avro-tools = callPackage ../development/tools/avro-tools { };
>  
> +  avr-sim = callPackage ../by-name/av/avr-sim/package.nix { };

Removed the line.
