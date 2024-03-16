From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shell_gpt: 1.0.1 -> 1.4.0
Date: Sat, 16 Mar 2024 19:01:31 +0000
Message-ID: <296104.rc1527222524@nixpkgs.nixlore.dev>
In-Reply-To: <296104.rc1527207841@nixpkgs.nixlore.dev>
References: <296104@nixpkgs.nixlore.dev> <296104.rc1527207841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296104#discussion_r1527222524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.6.4";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Af52TGnkqY/t0cPkHoRfhFqa/tuOpQXAI/fFfMTcM4Y=";
> +  };
> +

I looked into enabling tests, but it requires an openai key and network for the majority of the tests. So realistically we wouldn't be able to catch regressions this way anyway because it depends on external systems.
