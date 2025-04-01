From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-http-antispam: init at 0.3.0
Date: Tue, 01 Apr 2025 20:26:40 +0000
Message-ID: <391313.rc2023630627@nixpkgs.nixlore.dev>
In-Reply-To: <391313.patch.95d96e1d7b24@nixpkgs.nixlore.dev>
References: <391313@nixpkgs.nixlore.dev> <391313.patch.95d96e1d7b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391313#discussion_r2023630627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  pythonImportsCheck = [ "synapse_http_antispam" ];
> +
> +  buildInputs = [ matrix-synapse-unwrapped ];
> +  propagatedBuildInputs = [ twisted ];

I think this is suppoesd to be called `dependencies` nowadays.
