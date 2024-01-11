From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Thu, 11 Jan 2024 06:51:50 +0000
Message-ID: <280084.rc1448367922@nixpkgs.nixlore.dev>
In-Reply-To: <280084.rc1447801319@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.rc1447801319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1448367922
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kplex/default.nix b/pkgs/applications/misc/kplex/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/bin
> +    cp kplex $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A multiplexer for various nmea 0183 interfaces";
> +    homepage = "https://www.stripydog.com/kplex/";
> +    license = licenses.gpl3;

gpl3Plus i this case, if you read the part before the license starts it says 
> either version 3 of the License, or
(at your option) any later version.
