From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 15:26:52 +0000
Message-ID: <300570.rc1546448225@nixpkgs.nixlore.dev>
In-Reply-To: <300570.rc1545944551@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev> <300570.rc1545944551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1546448225
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchurl
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

so should i be placing it in pkgs/development/libraries or another location?
