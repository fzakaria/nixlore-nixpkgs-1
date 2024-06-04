From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Tue, 04 Jun 2024 16:16:32 +0000
Message-ID: <317131.rc1626288683@nixpkgs.nixlore.dev>
In-Reply-To: <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r1626288683
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/dnanexus/dx-toolkit/blob/master/CHANGELOG.md";
> +    description = "DNAnexus Python API";
> +    homepage = "https://github.com/dnanexus/dx-toolkit/tree/master/src/python";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [giang];
> +  };

```suggestion
   mainProgram = "dx";
  };
```
