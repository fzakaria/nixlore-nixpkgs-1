From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Tue, 05 Nov 2024 17:05:10 +0000
Message-ID: <305426.rc1829717489@nixpkgs.nixlore.dev>
In-Reply-To: <305426.rc1829533569@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.rc1829533569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1829717489
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pname = "sphinxcontrib_moderncmakedomain";
> +    hash = "sha256-NYfe8kH/JXfQu+8RgQoILp3sG3ij1LSgZiQLXz3BtbI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    sphinx
> +  ];

Done! Thanks for the feedback.
