From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Thu, 15 Feb 2024 13:25:30 +0000
Message-ID: <283610.rc1491005973@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1882755942@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1882755942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1491005973
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "A vehicle service records and maintainence tracker";
> +    longDescription = ''
> +      A self-hosted, open-source, unconventionally-named vehicle maintenance records and fuel mileage tracker.
> +
> +      LubeLogger by Hargata Softworks is licensed under the MIT License for individual and personal use. Commercial users and/or corporate entities are required to maintain an active subscription in order to continue using LubeLogger.
> +    '';
> +    homepage = "https://lubelogger.com";
> +    changelog = "https://github.com/hargata/lubelog/releases/tag/v1.1.5";

```suggestion
    changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
```
