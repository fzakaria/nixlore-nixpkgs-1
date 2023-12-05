From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 16:21:42 +0000
Message-ID: <272255.rc1415907821@nixpkgs.nixlore.dev>
In-Reply-To: <272255.rc1415841562@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.rc1415841562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1415907821
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "nh";
> +
> +  src = fetchFromGitHub {
> +    owner = "ViperML";
> +    repo = "nh";
> +    rev = version;
> +    hash = "sha256-V5TQ/1loQnegDjfLh61DxBWEQZivYEBq2kQpT0fn2cQ=";
> +  };

Oops. Going to fix that. Thx !
