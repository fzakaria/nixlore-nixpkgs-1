From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 14 Nov 2023 15:34:47 +0000
Message-ID: <267461.rc1392795065@nixpkgs.nixlore.dev>
In-Reply-To: <267461.r1730032574@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.r1730032574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1392795065
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "geophile";
> +    repo = "marcel";
> +    rev = "ed96ef5da31e7c099e22f11911af28eb4425d4d5";
> +    hash = "sha256-503JqQb29Uwd3rm2r49accFl3pWjaX/BNziO4iZJmJ4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools

why is this needed?
