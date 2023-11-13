From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Mon, 13 Nov 2023 22:37:07 +0000
Message-ID: <267240.rc1391777855@nixpkgs.nixlore.dev>
In-Reply-To: <267240.rc1391588108@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev> <267240.rc1391588108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#discussion_r1391777855
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/avr-sim/default.nix b/pkgs/development/tools/avr-sim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    cp avr_sim $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "AVR assembler simulator for the stepwise execution of assembler source code - with many extras.";

Fixed.
