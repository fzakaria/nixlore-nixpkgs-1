From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 08:08:37 +0000
Message-ID: <267461.rc1393803820@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1392790410@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1392790410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1393803820
X-GitHub-Login: KUD-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, psutil
> +, makeWrapper
> +, python3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "marcel";
> +  version = "0.17.0-unstable-2023-11-11";

Using stable version now.
