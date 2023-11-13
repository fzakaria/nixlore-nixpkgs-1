From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Mon, 13 Nov 2023 09:47:27 +0000
Message-ID: <266592.rc1390851615@nixpkgs.nixlore.dev>
In-Reply-To: <266592.r1726905144@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.r1726905144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1390851615
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmo-rtl-sdr/package.nix b/pkgs/by-name/os/osmo-rtl-sdr/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-DWITH_RPC=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Software to turn the RTL2832U into a SDR receiver";
> +    homepage = "https://gitea.osmocom.org/sdr/rtl-sdr";
> +    license = licenses.gpl2Plus;
> +    maintainers = [];

The package should have a maintainer. Do you want to add yourself here?
