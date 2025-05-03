From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sat, 03 May 2025 23:51:30 +0000
Message-ID: <403889.rc2072486031@nixpkgs.nixlore.dev>
In-Reply-To: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072486031
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +        glibc
> +      ]
> +    else
> +      [ ];
> +
> +  source =
> +    sources.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");

```suggestion
      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
