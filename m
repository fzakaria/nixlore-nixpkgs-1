From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 12:02:49 +0000
Message-ID: <316852.rc1624300365@nixpkgs.nixlore.dev>
In-Reply-To: <316852.rc1624274761@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev> <316852.rc1624274761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#discussion_r1624300365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdr-j-fm/default.nix b/pkgs/applications/radio/sdr-j-fm/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +  postInstall = ''
> +    # Weird default of upstream
> +    mv $out/linux-bin $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Sdr-j fm software";

> (is a bit more descriptive and does not contain the name of the package)

Thanks!
