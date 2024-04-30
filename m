From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Tue, 30 Apr 2024 05:14:38 +0000
Message-ID: <306644.rc1584142863@nixpkgs.nixlore.dev>
In-Reply-To: <306644.rc1580231913@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.rc1580231913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1584142863
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-9yrQ721fHUxXEZ0mh27SB8yoUH67ltOktUq3kr4qrBc=";
> +  };
> +
> +  dontBuild = true;
> +
> +  buildInputs = [
> +    wget

wget is not a build input, this is not needed
