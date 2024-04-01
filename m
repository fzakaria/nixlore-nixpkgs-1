From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 04:53:37 +0000
Message-ID: <300570.rc1545959943@nixpkgs.nixlore.dev>
In-Reply-To: <300570.rc1545944700@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev> <300570.rc1545944700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1545959943
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "https://gitlab.torproject.org/tpo/network-health/stem/-/archive/master/stem-master.zip";
> +    sha256 = "sha256-qHvg/T8oU9vtyPWK/fXxIPJlg1FPCc76SzdOTw5iNcQ=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +
> +  dontUseSetuptoolsCheck = true;

Failing tests.
