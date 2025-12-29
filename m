From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:26:42 +0000
Message-ID: <415364.rc2651875085@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.736a81024deb@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.736a81024deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651875085
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diastatic-malt/default.nix b/pkgs/development/python-modules/diastatic-malt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    termcolor
> +  ];
> +
> +  pythonImportsCheck = [ "malt" ];
> +
> +  meta = {
> +    homepage = "https://github.com/PennyLaneAI/diastatic-malt";
> +    description = "Source-to-source transformations and operator overloading in Python";

Can remove "in Python" as implied.
