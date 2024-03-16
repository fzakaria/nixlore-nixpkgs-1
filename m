From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shell_gpt: 1.0.1 -> 1.4.0
Date: Sat, 16 Mar 2024 17:48:45 +0000
Message-ID: <296104.rc1527207841@nixpkgs.nixlore.dev>
In-Reply-To: <296104.patch.5ed4f2a3cb64@nixpkgs.nixlore.dev>
References: <296104@nixpkgs.nixlore.dev> <296104.patch.5ed4f2a3cb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296104#discussion_r1527207841
X-GitHub-Login: sarahec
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

If you fetch from github, this will also run the unit tests as part of the build. That's especially helpful with the AI/ML landscape changing so fast.)
