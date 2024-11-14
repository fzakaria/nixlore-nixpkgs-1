From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.trec-car-tools: init at 2.6
Date: Thu, 14 Nov 2024 16:45:47 +0000
Message-ID: <273185.rc1842571888@nixpkgs.nixlore.dev>
In-Reply-To: <273185.patch.7274a35eaa37@nixpkgs.nixlore.dev>
References: <273185@nixpkgs.nixlore.dev> <273185.patch.7274a35eaa37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273185#discussion_r1842571888
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trec-car-tools/default.nix b/pkgs/development/python-modules/trec-car-tools/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-L84t4SAiT9VpsVHVvtNYpO0zTmQ4ibnj3+Plo9FdIcg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cbor
> +    numpy
> +  ];
> +

Please enable tests or explain why they are disabled.
