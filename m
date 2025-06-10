From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 10 Jun 2025 11:30:31 +0000
Message-ID: <415035.rc2137646860@nixpkgs.nixlore.dev>
In-Reply-To: <415035.rc2134824855@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.rc2134824855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2137646860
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

I added a test to check the version. It was more difficult than I thought, because the program needs a location for it's configuration file and pulseaudio must be running before any command can be run.
