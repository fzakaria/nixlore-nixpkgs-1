From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.llama-index: init at 0.9.13
Date: Fri, 15 Dec 2023 12:27:46 +0000
Message-ID: <273251.rc1427921703@nixpkgs.nixlore.dev>
In-Reply-To: <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev> <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251#discussion_r1427921703
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "llama_index";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-sXG9yhls3zPHGYCSCJMDp4T02O4kCDp7pr40aWEplt8=";
> +  };
> +
> +  nativeBuildInputs = [ python.pkgs.poetry-core ];
> +
> +  propagatedBuildInputs = [

Could you please add the exact dependencies?
https://github.com/run-llama/llama_index/blob/b4e7537eacceffa36c0931a15df3fad311997a3a/pyproject.toml#L44

Also, please consider adding optional-dependencies.

For readability, I recommend ordering the inputs alphabetically or in the same order as upstream.
