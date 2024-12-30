From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Mon, 30 Dec 2024 02:48:00 +0000
Message-ID: <353086.rc1899246534@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832644539@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832644539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1899246534
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-4w/1jWTdQ+Gezt3RARahonrR2YiMxCRcdfK9qbA4Tnc=";
> +  };
> +
> +  nativeBuildInputs = [

I'm sorry for not getting back to you sooner. I was overwhelmed by the notification.
You are correct that `build-system` is python builder-specific.

You can find more information in the python section, https://nixos.org/manual/nixpkgs/unstable/#handling-dependencies
