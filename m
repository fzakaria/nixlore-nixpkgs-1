From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Tue, 29 Apr 2025 07:02:44 +0000
Message-ID: <402608.rc2065657301@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2064970039@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2064970039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2065657301
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pycryptotools" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/Toporin/pycryptotools";
> +    description = "Pycryptotools, Python library for Crypto coins signatures and transactions";
> +    homepage = "https://github.com/Toporin/pycryptotools";

Yes this is pretty strange as there are the links available on pypi.
May I just put the pypi link ?
