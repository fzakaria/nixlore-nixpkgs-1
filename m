From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioasm: init at 1.5.1
Date: Wed, 08 Nov 2023 01:29:28 +0000
Message-ID: <266096.rc1385844593@nixpkgs.nixlore.dev>
In-Reply-To: <266096.rc1385526887@nixpkgs.nixlore.dev>
References: <266096@nixpkgs.nixlore.dev> <266096.rc1385526887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266096#discussion_r1385844593
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pioasm/package.nix b/pkgs/by-name/pi/pioasm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Assemble PIO programs for Raspberry Pi Pico";
> +    homepage = "https://github.com/raspberrypi/pico-sdk";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ emilytrau ];
> +    platforms = platforms.unix;

This should already be default since it's the same as the package name?
