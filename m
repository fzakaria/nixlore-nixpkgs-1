From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-llms-llama-cpp: init at 0.3.0
Date: Fri, 21 Feb 2025 19:30:29 +0000
Message-ID: <360514.rc1966062503@nixpkgs.nixlore.dev>
In-Reply-To: <360514.patch.e009b313dde7@nixpkgs.nixlore.dev>
References: <360514@nixpkgs.nixlore.dev> <360514.patch.e009b313dde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360514#discussion_r1966062503
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix b/pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "llama_index.llms.llama_cpp"
> +  ];
> +
> +  meta = {
> +    description = "Llama-index llms llama cpp integration";
> +    homepage = "https://pypi.org/project/llama-index-llms-llama-cpp/";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

all new packages need maintainers
