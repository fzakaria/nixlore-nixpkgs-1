From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Fri, 10 Nov 2023 05:12:40 +0000
Message-ID: <266592.rc1388912624@nixpkgs.nixlore.dev>
In-Reply-To: <266592.r1724015190@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.r1724015190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1388912624
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/osmo-rtl-sdr/default.nix b/pkgs/applications/radio/osmo-rtl-sdr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-DWITH_RPC=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Software to turn the RTL2832U into a SDR receiver";
> +    homepage = "https://gitea.osmocom.org/sdr/rtl-sdr";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux ++ platforms.darwin;

maintainers meta is required, even if empty.
