From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 06:54:19 +0000
Message-ID: <359718.rc1861604705@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861604705
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embedchain/default.nix b/pkgs/development/python-modules/embedchain/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  inherit version;
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  src = "${repo}/embedchain";

I think there's a better way to do that, I don't remember it at the moment, maybe @GaetanLepage knows ?
