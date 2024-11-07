From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Thu, 07 Nov 2024 17:13:26 +0000
Message-ID: <353928.rc1833060731@nixpkgs.nixlore.dev>
In-Reply-To: <353928.rc1832967550@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.rc1832967550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1833060731
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-Tj7v4gmqiQBaCjTRUlc5QkVpcp7im15kqN1Rxevat38=";
> +  };
> +
> +  pythonImportsCheck = [ "terminaltables3" ];
> +
> +  # doesn't have any tests
> +  doCheck = false;

Very weird. I can replicate the failing tests. But I wonder why nearly every test got touched in the `4.0.0` commit https://github.com/matthewdeanmartin/terminaltables3/commit/f1c465b36eb9b91a984d8864b21376e7c37075b8
