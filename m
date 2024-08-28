From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:37:27 +0000
Message-ID: <325630.rc1734340582@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1676870898@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1676870898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1734340582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    ++ optionals enablePython [
> +      python3
> +    ]
> +    ++ optionals enablePython pythonInputs;
> +
> +  doInstallCheck = false;
> +
> +  pythonPath = optionals enablePython pythonInputs;

We need a proper python package then which can be build and installed and then used as a normal python package.
