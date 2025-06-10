From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 10 Jun 2025 15:37:50 +0000
Message-ID: <415035.rc2138233386@nixpkgs.nixlore.dev>
In-Reply-To: <415035.rc2134824855@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.rc2134824855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2138233386
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libappindicator
> +    libpulseaudio
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
> +  ];
> +

The test i wrote works now so i would leave it in. It was good practice.
