From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Mon, 13 Nov 2023 19:26:12 +0000
Message-ID: <267240.rc1391588108@nixpkgs.nixlore.dev>
In-Reply-To: <267240@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#discussion_r1391588108
X-GitHub-Login: bjornfor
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

Nit: meta.description should not end with a dot.
