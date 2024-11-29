From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hebi-py: init at 2.7.9
Date: Fri, 29 Nov 2024 07:40:00 +0000
Message-ID: <351799.rc1863079996@nixpkgs.nixlore.dev>
In-Reply-To: <351799.r2469269460@nixpkgs.nixlore.dev>
References: <351799@nixpkgs.nixlore.dev> <351799.r2469269460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351799#discussion_r1863079996
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebi/default.nix b/pkgs/development/python-modules/hebi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    numpy
> +    pyyaml
> +  ];
> +

```suggestion

  doCheck = false; # no tests

```
