From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Wed, 29 Nov 2023 17:11:15 +0000
Message-ID: <267240.rc1409620898@nixpkgs.nixlore.dev>
In-Reply-To: <267240@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#discussion_r1409620898
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -330,6 +330,8 @@ with pkgs;
>  
>    avro-tools = callPackage ../development/tools/avro-tools { };
>  
> +  avr-sim = callPackage ../by-name/av/avr-sim/package.nix { };

This line in all-packages.nix can be removed thanks to the pkgs/by-name magic.
