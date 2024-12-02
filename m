From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 02 Dec 2024 17:58:49 +0000
Message-ID: <357608.rc1866338732@nixpkgs.nixlore.dev>
In-Reply-To: <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1866338732
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      within FPGA-based hardware devices.
> +    '';
> +    platforms = lib.platforms.linux;
> +    homepage = "https://ipbus.web.cern.ch/";
> +    maintainers = [ lib.maintainers.bashsu ];
> +    mainProgram = "ipbus-uhal";
> +  };
> +}

```suggestion
})
```
