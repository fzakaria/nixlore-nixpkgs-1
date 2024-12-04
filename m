From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 13:31:36 +0000
Message-ID: <359718.rc1869503746@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.1d597d43aaa6@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.1d597d43aaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869503746
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agentops/default.nix b/pkgs/development/python-modules/agentops/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "agentops" ];
> +
> +  passthru.updateScript = gitUpdater { };

```suggestion
```
`buildPythonPackage/buildPythonApplication` sets `updateScript` by default.
Same for other derivations.
