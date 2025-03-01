From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 16:10:31 +0000
Message-ID: <386013.rc1976443975@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404843@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976443975
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uwsgi-chunked/default.nix b/pkgs/development/python-modules/uwsgi-chunked/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = version;
> +    hash = "sha256-5TNCnQhnT1gAblgs+AAW62HoNDPM54hpxgCnYl07j3I=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "uwsgi_chunked" ];
> +

Testing this would require setting up a testing instance via docker
