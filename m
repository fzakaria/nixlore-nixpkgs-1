From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardrb: init at 1.35.1
Date: Tue, 14 May 2024 13:04:02 +0000
Message-ID: <310929.rc1599995738@nixpkgs.nixlore.dev>
In-Reply-To: <310929.patch.e8cbcaa5069b@nixpkgs.nixlore.dev>
References: <310929@nixpkgs.nixlore.dev> <310929.patch.e8cbcaa5069b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310929#discussion_r1599995738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -1151,21 +1151,21 @@
> [...]
>      source = {
>        remotes = ["https://rubygems.org"];
> -      sha256 = "0w3xhay1z7qx9ab04wmy5p4f1fadvqa6239kib256wsiyvcj595h";
> +      sha256 = "1wr5gxnr158scdp56zj1x5q47iaxbpm84nc75vyi6nqzyl4bmln4";
>        type = "gem";
>      };
> -    version = "1.19.1";
> +    version = "2.0.0";

We mostly want to stay on 1.X.X for now
