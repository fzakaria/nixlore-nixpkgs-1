From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 04:06:55 +0000
Message-ID: <300570.rc1545943443@nixpkgs.nixlore.dev>
In-Reply-To: <300570@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1545943443
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "stem";
> +  version = "1.8.2";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.torproject.org/tpo/network-health/stem/-/archive/master/stem-master.zip";

URL needs to be stable, eg fetch same code
